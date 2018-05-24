From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it possible to revive rpm-14.3 alongside rpm-14.4
Date: Thu, 24 May 2018 11:50:42 +0000
Message-ID: <40683.c391686088@nixpkgs.nixlore.dev>
In-Reply-To: <40683@nixpkgs.nixlore.dev>
References: <40683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40683#issuecomment-391686088
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the issue using this
```+  nixpkgs.config.packageOverrides = pkgs: {
+    rpm =
+      if ((builtins.substring 0 5 lib.nixpkgsVersion) < "18.03")
+        then pkgs.rpm
+      else (
+        lib.overrideDerivation pkgs.rpm (a: rec {
+          name = "rpm-${version}";
+          version = "4.13.0.1";
+          src = pkgs.fetchurl {
+            url = "http://ftp.rpm.org/releases/rpm-4.13.x/rpm-${version}.tar.bz2";
+            sha256 = "27fc7ba7d419622b1ce34d6507aa70b0808bc344021d298072a0c2ec165f9b0d";
+          };
+          patches = [ ./rpm-4.13.0.1-bfd-config.patch ];
+       }));
+  };

Thanks for the help.
