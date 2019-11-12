From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 3.10.0 -> 3.11.0, fix build
Date: Tue, 12 Nov 2019 13:45:31 +0000
Message-ID: <73164.rc345211849@nixpkgs.nixlore.dev>
In-Reply-To: <73164.patch.29ebc933cedd@nixpkgs.nixlore.dev>
References: <73164@nixpkgs.nixlore.dev> <73164.patch.29ebc933cedd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73164#discussion_r345211849
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yara/default.nix b/pkgs/tools/security/yara/default.nix
> @@ -1,21 +1,29 @@
> [...]
>    };
>  
> -  buildInputs = [ autoconf automake libtool pcre]
> +  # See: https://github.com/VirusTotal/yara/issues/1036
> +  # TODO: This patch should not be necessary in the next release
> +  patches = [
> +    (substituteAll {
> +    src = ./fix-issue-1036.patch;

Github has a pretty cool feature, you can get a generated patch from a url
```
(fetchpatch {
  url = "https://github.com/VirusTotal/yara/commit/04df811fa61fa54390b274bfcf56d7403c184404.patch";
  sha256 = stdenv.lib.fakeSha256; # replace
})
```
