From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Wed, 31 May 2017 22:11:33 +0000
Message-ID: <25600.c305332809@nixpkgs.nixlore.dev>
In-Reply-To: <25600@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#issuecomment-305332809
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thx for your pr. I propose :

```diff
@@ -38,10 +38,14 @@ stdenv.mkDerivation rec {
    version = "2.0.31";
    subVersion = "e675deb";
 
-   src = fetchurl {
-     url = "https://edgehill.s3-us-west-2.amazonaws.com/${version}-${subVersion}/linux-deb/x64/NylasMail.deb";
-     sha256 = "b036956174f998bd4a2662a1f59cb4a302465b3ed06c487de88ff2721e372f6e";
-   };
+   src =
+   if stdenv.system == "x86_64-linux" then
+     fetchurl {
+       url = "https://edgehill.s3-us-west-2.amazonaws.com/${version}-${subVersion}/linux-deb/x64/NylasMail.deb";
+       sha256 = "b036956174f998bd4a2662a1f59cb4a302465b3ed06c487de88ff2721e372f6e";
+     }
+   else
+     throw "NylasMail is not supported on ${stdenv.system}";
```

```diff
@@ -134,5 +138,6 @@ stdenv.mkDerivation rec {
      license = licenses.gpl3;
      maintainers = with maintainers; [ johnramsden ];
      homepage = https://nylas.com;
+     platforms = [ "x86_64-linux" ];
    };
 }
```
and today version is 2.0.32-fec7941.

regards
