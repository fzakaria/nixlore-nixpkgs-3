From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove redundant -w from ldflags
Date: Wed, 30 Dec 2026 00:11:52 +0000
Message-ID: <601119.rc5092675825@nixpkgs.nixlore.dev>
In-Reply-To: <601119.patch.8263e5c0b79f@nixpkgs.nixlore.dev>
References: <601119@nixpkgs.nixlore.dev> <601119.patch.8263e5c0b79f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601119#discussion_r5092675825
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230001152.ZybpeB2VlGOivHgyUzbg0E4pRxJRAvob2PWg0VspSOM@z>

> diff --git a/pkgs/by-name/si/sif/package.nix b/pkgs/by-name/si/sif/package.nix
> @@ -26,9 +26,7 @@ buildGoModule (finalAttrs: {
>    env.CGO_ENABLED = 0;
>  
>    ldflags = [
> -    "-s"
> -    "-w"
> -    # upstream stamps the lowercase main.version, see cmd/sif/main.go
> +    "-s" # upstream stamps the lowercase main.version, see cmd/sif/main.go

```suggestion
    "-s"
    # upstream stamps the lowercase main.version, see cmd/sif/main.go
```
