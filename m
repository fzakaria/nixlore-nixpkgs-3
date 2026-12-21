From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.spook: 5.12.0 -> 6.1.0
Date: Mon, 21 Dec 2026 21:42:46 +0000
Message-ID: <605311.rc5008352615@nixpkgs.nixlore.dev>
In-Reply-To: <605311.patch.0a7d59eeb739@nixpkgs.nixlore.dev>
References: <605311@nixpkgs.nixlore.dev> <605311.patch.0a7d59eeb739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605311#discussion_r5008352615
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221214246.Ms0ndfBEx4wseCi1xrg-5kxLZviuZo4PCsG9yYSSIno@z>

> diff --git a/pkgs/servers/home-assistant/custom-components/spook/package.nix b/pkgs/servers/home-assistant/custom-components/spook/package.nix
> @@ -32,57 +34,51 @@ buildHomeAssistantComponent (finalAttrs: {
>  
>    dependencies = [
>      cronsim
> +    skia-pathops
>    ];
>  
> +  postInstall = ''

We're missing `custom_components/spook/static/` in the build output, so the sidebar, dashboard cards and icons won't load. Can we run `npm run build:release` in `frontend/` like [upstream does](https://github.com/frenck/spook/blob/v6.1.0/.github/workflows/release.yaml#L33-L37)?
