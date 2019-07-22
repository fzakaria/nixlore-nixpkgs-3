From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fxlinuxprintutil: init at 1.1.1-1
Date: Mon, 22 Jul 2019 07:52:02 +0000
Message-ID: <65250.rc305713245@nixpkgs.nixlore.dev>
In-Reply-To: <65250.rc305709221@nixpkgs.nixlore.dev>
References: <65250@nixpkgs.nixlore.dev> <65250.rc305709221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65250#discussion_r305713245
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix b/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  debPlatform =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then "amd64"
> +    else if stdenv.hostPlatform.system == "i686-linux" then "i386"
> +         else throw "Unsupported system: ${stdenv.hostPlatform.system}";
> +in
> +stdenv.mkDerivation rec {
> +  name = "fxlinuxprintutil-${version}";
> +  version = "1.1.1-1";

it’s the version that the vendor has given the Debian and RPM packages

```
% curl -O --user-agent Mozilla/5.0 https://onlinesupport.fujixerox.com/driver_downloads/fxlinuxpdf112119031.zip
% unzip fxlinuxpdf112119031.zip 
Archive:  fxlinuxpdf112119031.zip
   creating: fxlinuxpdf112119031/
  inflating: fxlinuxpdf112119031/fxlinuxprint-1.1.2-1.i386.rpm  
  inflating: fxlinuxpdf112119031/fxlinuxprint-1.1.2-1.x86_64.rpm  
  inflating: fxlinuxpdf112119031/fxlinuxprintutil-1.1.1-1.i386.rpm  
  inflating: fxlinuxpdf112119031/fxlinuxprintutil-1.1.1-1.x86_64.rpm  
  inflating: fxlinuxpdf112119031/fxlinuxprintutil_1.1.1-1_amd64.deb  
  inflating: fxlinuxpdf112119031/fxlinuxprintutil_1.1.1-1_i386.deb  
  inflating: fxlinuxpdf112119031/fxlinuxprint_1.1.2-1_amd64.deb  
  inflating: fxlinuxpdf112119031/fxlinuxprint_1.1.2-1_i386.deb  
  inflating: fxlinuxpdf112119031/Readme.txt  
```
