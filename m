From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Sun, 16 Apr 2017 21:25:36 +0000
Message-ID: <23026.rc111692416@nixpkgs.nixlore.dev>
In-Reply-To: <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111692416
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -131,12 +131,13 @@ in rec {
> [...]
> -    # we move to a higher version. I'd pull the specific patch from upstream but it doesn't apply cleanly.
> +    # Until 1.11.9 is released, we do this :)
>      patchPhase = ''
>        substituteInPlace src/libexpr/json-to-value.cc \
>          --replace 'std::less<Symbol>, gc_allocator<Value *>' \
>                    'std::less<Symbol>, gc_allocator<std::pair<const Symbol, Value *> >'
> +
> +      sed -i '/if (settings.readOnlyMode) {/a curSchema = getSchema();' src/libstore/local-store.cc

What's this?
