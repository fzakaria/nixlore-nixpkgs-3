From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove redundant -w from ldflags
Date: Wed, 30 Dec 2026 00:11:29 +0000
Message-ID: <601119.rc5092672974@nixpkgs.nixlore.dev>
In-Reply-To: <601119.patch.8263e5c0b79f@nixpkgs.nixlore.dev>
References: <601119@nixpkgs.nixlore.dev> <601119.patch.8263e5c0b79f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601119#discussion_r5092672974
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230001129.xWQrpdh8xEPZ1sGRxhv5ididDhzrd0KhlzNprhJv7_U@z>

> diff --git a/pkgs/by-name/sc/scmpuff/package.nix b/pkgs/by-name/sc/scmpuff/package.nix
> @@ -28,9 +28,7 @@ buildGoModule (finalAttrs: {
>    '';
>  
>    ldflags = [
> -    "-s"
> -    "-w"
> -    # see .goreleaser.yml in the repository
> +    "-s" # see .goreleaser.yml in the repository

```suggestion
    "-s"
    # see .goreleaser.yml in the repository
```
