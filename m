From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sat, 10 Nov 2018 11:56:55 +0000
Message-ID: <44076.c437578833@nixpkgs.nixlore.dev>
In-Reply-To: <44076@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#issuecomment-437578833
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nodejs` is Node.js 8.12.0, `nodejs-10_x` is Node.js 10.12.0. If Lumo only works with the latter, you could either explicitly require that version in arg attrset:

```
 { stdenv, fetchurl, clojure,
-  nodejs, yarn2nix, jre, unzip,
+ nodejs-10_x, yarn2nix, jre, unzip,
   python, openssl }:
```

Or inject override in `callPackage`:

```
- lumo = callPackage ../development/interpreters/clojurescript/lumo {}; 
+ lumo = callPackage ../development/interpreters/clojurescript/lumo {
   nodejs = nodejs-10_x;
 };
```
