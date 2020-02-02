From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fusee-interface-tk: init at 1.0.0
Date: Sun, 02 Feb 2020 10:34:22 +0000
Message-ID: <79082.rc373835279@nixpkgs.nixlore.dev>
In-Reply-To: <79082.patch.27fd4c95261d@nixpkgs.nixlore.dev>
References: <79082@nixpkgs.nixlore.dev> <79082.patch.27fd4c95261d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79082#discussion_r373835279
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fusee-interface-tk/default.nix b/pkgs/applications/misc/fusee-interface-tk/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv , fetchFromGitHub , python3 , makeWrapper }: 
> +
> +let pythonEnv = python3.withPackages(ps: [ ps.tkinter ps.pyusb ]); 
> +in stdenv.mkDerivation {

Consider using:
```suggestion
buildPythonApplication rec { 
```
