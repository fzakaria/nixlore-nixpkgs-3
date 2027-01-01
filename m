From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpoller: modernize
Date: Fri, 01 Jan 2027 23:58:06 +0000
Message-ID: <610360.rc5119611280@nixpkgs.nixlore.dev>
In-Reply-To: <610360.patch.a43278d89e0d@nixpkgs.nixlore.dev>
References: <610360@nixpkgs.nixlore.dev> <610360.patch.a43278d89e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610360#discussion_r5119611280
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101235806.QtYqCbRtmarmCKTHKm7Tn3IRSbwOpihO50hPZvsmmoU@z>

> diff --git a/pkgs/by-name/un/unpoller/package.nix b/pkgs/by-name/un/unpoller/package.nix
> @@ -8,29 +8,39 @@
> [...]
>  
>    vendorHash = "sha256-9B6Lhi7jWn5u2Iig3c49ky8kYaNlFiefIVwYdnOEsIo=";
>  
>    ldflags = [
> -    "-w"
>      "-s"
> -    "-X golift.io/version.Version=${finalAttrs.version}"
> +    "-w"

```suggestion

```
`-w` is implied by `-s`: https://go.dev/doc/go1.22#linker
