From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `who` and `w` doesn't show the X session and X consoles when using slim or SDDM for DM
Date: Tue, 04 Oct 2016 13:00:53 +0000
Message-ID: <19220.c251380952@nixpkgs.nixlore.dev>
In-Reply-To: <19220@nixpkgs.nixlore.dev>
References: <19220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19220#issuecomment-251380952
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe:

``` diff
% diff -aur /etc/pam.d/{login,slim}
--- /etc/pam.d/login    1970-01-01 01:00:01.000000000 +0100
+++ /etc/pam.d/slim     1970-01-01 01:00:01.000000000 +0100
@@ -32,7 +32,7 @@
 session required pam_unix.so
 session required pam_loginuid.so

-session required /nix/store/zgb9gjka8irr7qzpzg07qmjvs788w4l7-linux-pam-1.2.1/lib/security/pam_lastlog.so silent
+
```
