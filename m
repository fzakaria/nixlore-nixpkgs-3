From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Tue, 02 Jan 2018 16:40:16 +0000
Message-ID: <33312.rc159263487@nixpkgs.nixlore.dev>
In-Reply-To: <33312.rc159256099@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev> <33312.rc159256099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#discussion_r159263487
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -26,12 +26,28 @@ rec {
> [...]
> +  cleanSource = filterSource cleanSourceFilter;
> +
> +  # Like `builtins.filterSource`, except it will compose with itself,
> +  # allowing you to chain multiple calls together without any
> +  # intermediate copies being put in the nix store.
> +  filterSource = f: src:
> +    let isPath = builtins.typeOf src == "path";
> +    in assert isLocalSource src; rec {

I don't think it's a good idea to allow filterSource to accept inputs that it won't filter. That would be very misleading
