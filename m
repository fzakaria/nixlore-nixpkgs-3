From: "d0s1s" <23323869+d0s1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-pam: fix selinux-lockdir.patch for 1.7.4
Date: Sat, 26 Dec 2026 20:10:17 +0000
Message-ID: <607748.patch.cef2b6b4b2fa@nixpkgs.nixlore.dev>
In-Reply-To: <607748@nixpkgs.nixlore.dev>
References: <607748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607748/commits/cef2b6b4b2fab43e51e12095ff849ba7a5333dfb
X-GitHub-Login: d0s1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-pam/selinux-lockdir.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linux-pam/selinux-lockdir.patch b/pkgs/by-name/li/linux-pam/selinux-lockdir.patch
index da07186041d7..4d62c5a98219 100644
--- a/pkgs/by-name/li/linux-pam/selinux-lockdir.patch
+++ b/pkgs/by-name/li/linux-pam/selinux-lockdir.patch
@@ -4,7 +4,7 @@
      subdir_done()
    endif
    pam_module_deps += [libselinux]
--  sepermit_lockdir = localstatedir / 'run' / 'sepermit'
+-  sepermit_lockdir = runstatedir / 'sepermit'
 +  sepermit_lockdir = '/run/sepermit'
    pam_module_c_args += ['-DSEPERMIT_LOCKDIR="@0@"'.format(sepermit_lockdir)]
  endif
