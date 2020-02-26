From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Wed, 26 Feb 2020 16:38:54 +0000
Message-ID: <80931.c591522296@nixpkgs.nixlore.dev>
In-Reply-To: <80931@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#issuecomment-591522296
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that the [FHS branch](https://github.com/pymumu/smartdns/pull/391) works correctly with the following patch:

```patch
--- a/pkgs/tools/networking/smartdns/default.nix
+++ b/pkgs/tools/networking/smartdns/default.nix
@@ -4,41 +4,28 @@ stdenv.mkDerivation rec {
   pname = "smartdns";
   version = "30";
 
-  src = fetchFromGitHub {
-    owner = "pymumu";
-    repo = pname;
-    rev = "Release${version}";
-    sha256 = "1zj1ajvdnpmdal87j7fyn0xdd0ydjii1nvgwgacv2j311b6fdrk7";
-  };
-
-  patches = [
-    # TODO: A patch is needed by now since the upstream doesn't follow the FHS guideline. It should not be the case in the future.
-    (fetchpatch {
-      url =
-        "https://git.archlinux.org/svntogit/community.git/plain/trunk/systemd.patch?h=packages/smartdns&id=c15e81742c93e24c47de59a956f1d0d0f7156f0a";
-      name = "systemd.nix";
-      sha256 = "0jxzsgxz6y1a4mvwk6d5carxv4nxsswpfs1a6jkplzy2gr0g8281";
-    })
-  ];
-
-  patchFlags = [ "-p1" "systemd/smartdns.service" ];
+  # src = fetchFromGitHub {
+  #   owner = "pymumu";
+  #   repo = pname;
+  #   rev = "Release${version}";
+  #   sha256 = "1zj1ajvdnpmdal87j7fyn0xdd0ydjii1nvgwgacv2j311b6fdrk7";
+  # };
 
-  postPatch = ''
-    substituteInPlace systemd/smartdns.service --replace /usr/bin/smartdns $out/bin/smartdns
-  '';
+  src = /home/jtojnar/Projects/smartdns;
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+  ];
 
-  makeFlags = [ "-C" "src" ];
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "SYSTEMDSYSTEMUNITDIR=${placeholder "out"}/lib/systemd/system"
+    "RUNSTATEDIR=/run"
+  ];
 
-  # TODO: Manual installation is needed by now due to upstream issue.
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 systemd/smartdns.service $out/etc/systemd/system/smartdns.service
-    install -Dm644 etc/default/smartdns $out/etc/default/smartdns
-    install -Dm755 src/smartdns $out/bin/smartdns
-    runHook postInstall
-  '';
+  installFlags = [
+    "SYSCONFDIR=${placeholder "out"}/etc"
+  ];
 
   meta = with stdenv.lib; {
     description =
```
