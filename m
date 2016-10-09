From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: 1.5.1 -> 1.5.3
Date: Sun, 09 Oct 2016 22:11:29 +0000
Message-ID: <19368.rc82532935@nixpkgs.nixlore.dev>
In-Reply-To: <19368.rc82510278@nixpkgs.nixlore.dev>
References: <19368@nixpkgs.nixlore.dev> <19368.rc82510278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19368#discussion_r82532935
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -18,11 +18,11 @@ assert enableTk -> (tcl != null)
> [...]
>    name = "matplotlib-${version}";
> -  version = "1.5.1";
> +  version = "1.5.3";
>  
>    src = fetchurl {
>      url = "mirror://pypi/m/matplotlib/${name}.tar.gz";
> -    sha256 = "3ab8d968eac602145642d0db63dd8d67c85e9a5444ce0e2ecb2a8fedc7224d40";
> +    sha256 = "1g7bhr6v3wdxyx29rfxgf57l9w19s79cdlpyi0h4y0c5ywwxr9d0";

The longer format is in base 16 (= hexadecimal) and the other one is in base 32. They are just two ways to write down a 256-bit checksum.

It is possible to convert between them using the `nix-hash` tool. For example

```
rycee@beta:~$ nix-hash --type sha256 --to-base16 1g7bhr6v3wdxyx29rfxgf57l9w19s79cdlpyi0h4y0c5ywwxr9d0
a0a5dc39f785014f2088fed2c6d2d129f0444f71afbb9c44f7bdf1b14d86ebbc
rycee@beta:~$ nix-hash --type sha256 --to-base32 a0a5dc39f785014f2088fed2c6d2d129f0444f71afbb9c44f7bdf1b14d86ebbc
1g7bhr6v3wdxyx29rfxgf57l9w19s79cdlpyi0h4y0c5ywwxr9d0
```
