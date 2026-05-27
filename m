From: "Zack Weinberg" <zack@owlfolio.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/security/pam: install unix_chkpwd wrapper with capabilities instead of setuid
Date: Wed, 27 May 2026 16:00:50 +0000
Message-ID: <524904.patch.77d32017d73f@nixpkgs.nixlore.dev>
In-Reply-To: <524904@nixpkgs.nixlore.dev>
References: <524904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524904/commits/77d32017d73f4d2e6b30fa441ebaefd2d11d696e
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pam_unix` module unconditionally relies on a helper binary,
`unix_chkpwd`, to read "shadow password" records from `/etc/shadow`.

The most important thing in a shadow password record is of course the
user's hashed password, if any, but there are also several other
fields, including some that can affect whether the user is allowed to
log in at all.  (See the [`shadow(5)`](https://man7.org/linux/man-pages/man5/shadow.5.html)
manpage for full detail.)  Therefore, unless the system’s PAM
configuration has been radically modified, `unix_chkpwd` is needed
*even if* access to accounts is entirely via means other than
passwords (e.g. SSH key only).

However, `unix_chkpwd` does not need to be installed setuid root.  The
only special privileges it needs are the ability to read `/etc/shadow`
and the ability to write audit logs.  This can be expressed using
capability bits: `CAP_DAC_READ_SEARCH` + `CAP_AUDIT_WRITE` is
sufficient.  Make that change to the wrapper configuration.

(`CAP_DAC_READ_SEARCH` gives read access to *all files on the system*,
which is still a lot more than what’s *necessary*, but substantially
narrower than full root privileges.  One could instead make
`/etc/shadow` group-readable and have `unix_chkpwd` be setgid to the
relevant group, but that wouldn’t be a two-line change anymore.)
---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index db800be0dcce..79f4c736479d 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -2675,7 +2675,7 @@ in
 
     security.wrappers = {
       unix_chkpwd = {
-        setuid = true;
+        capabilities = "cap_dac_read_search,cap_audit_write=ep";
         owner = "root";
         group = "root";
         source = "${package}/bin/unix_chkpwd";
