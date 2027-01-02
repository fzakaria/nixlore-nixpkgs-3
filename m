From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpoller: modernize
Date: Sat, 02 Jan 2027 16:18:50 +0000
Message-ID: <610360.rc5123239102@nixpkgs.nixlore.dev>
In-Reply-To: <610360.patch.35e0d51e655e@nixpkgs.nixlore.dev>
References: <610360@nixpkgs.nixlore.dev> <610360.patch.35e0d51e655e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610360#discussion_r5123239102
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102161850.hYmus187q04od8C_GcrzOFmalrwXMHchR3EuPE1tZOc@z>

> diff --git a/pkgs/by-name/un/unpoller/package.nix b/pkgs/by-name/un/unpoller/package.nix
> @@ -8,29 +8,38 @@
> [...]
>  
>    vendorHash = "sha256-9B6Lhi7jWn5u2Iig3c49ky8kYaNlFiefIVwYdnOEsIo=";
>  
>    ldflags = [
> -    "-w"
>      "-s"
> -    "-X golift.io/version.Version=${finalAttrs.version}"
> +    "-X=main.version=${finalAttrs.version}"

Given we're setting version can we also add versionCheckHook?
