From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Clean up git-series packaging, use OpenSSL 1.1
Date: Fri, 18 Oct 2019 21:16:42 +0000
Message-ID: <71334.rc336679186@nixpkgs.nixlore.dev>
In-Reply-To: <71334.patch.67b8f4e0a76d@nixpkgs.nixlore.dev>
References: <71334@nixpkgs.nixlore.dev> <71334.patch.67b8f4e0a76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71334#discussion_r336679186
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-series/default.nix b/pkgs/development/tools/git-series/default.nix
> @@ -13,21 +13,22 @@ buildRustPackage rec {
> [...]
> +  cargoSha256 = "09y4fvv279cm5sgbpmskascb7rrwqgya5w5wkpz1bgx6pzw3mc7y";
> +
> +  cargoPatches = [
> +    (fetchpatch {
> +      url = "https://github.com/Mic92/git-series/commit/3aa30a47d74ebf90b444dccdf8c153f07f119483.patch";
> +      sha256 = "06v8br9skvy75kcw2zgbswxyk82sqzc8smkbqpzmivxlc2i9rnh0";
> +    })
> +    (fetchpatch {

```suggestion
    # Update cargo.lock allowing OpenSSL 1.1.1 to be used.
    (fetchpatch {
```
