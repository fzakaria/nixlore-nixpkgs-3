From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpdf: 4.00 -> 4.02
Date: Fri, 13 Sep 2019 06:47:26 +0000
Message-ID: <68616.rc324054717@nixpkgs.nixlore.dev>
In-Reply-To: <68616.rc324047948@nixpkgs.nixlore.dev>
References: <68616@nixpkgs.nixlore.dev> <68616.rc324047948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68616#discussion_r324054717
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
> @@ -56,5 +71,10 @@ stdenv.mkDerivation {
>      '';
>      license = with licenses; [ gpl2 gpl3 ];
>      platforms = platforms.unix;
> +    maintainers = with maintainers; [ sikmir ];
> +    knownVulnerabilities = [

@jonringer It looks like a bug in `pkgs/stdenv/generic/check-meta.nix`, since evaluation failed with: 
```bash
$ nix-build -A xpdf
error: attribute 'name' missing, at /home/sikmir/nixpkgs/pkgs/stdenv/generic/check-meta.nix:70:52
$ cat ~/.config/nixpkgs/config.nix
{
    permittedInsecurePackages = [                                                                                                        
        "xpdf-4.01.01"                                                                                                                   
    ];
}
```
This fixes the problem:
```diff
-  pname = "xpdf";
-  version = "4.01.01";
+  name = "xpdf-4.01.01";
```
Other derivations that uses pname/version and has knownVulnerabilities are broken as well, e.g. see `autotrace`:
```bash
$ nix-build -A autotrace
error: attribute 'name' missing, at /home/sikmir/nixpkgs/pkgs/stdenv/generic/check-meta.nix:70:52
$ cat ~/.config/nixpkgs/config.nix
{
    permittedInsecurePackages = [                                                                                                        
        "autotrace-0.31.1"                                                                                                                   
    ];
}
```
