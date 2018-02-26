From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Android Cross compilation
Date: Mon, 26 Feb 2018 17:07:42 +0000
Message-ID: <35451.rc170664933@nixpkgs.nixlore.dev>
In-Reply-To: <35451.rc170657421@nixpkgs.nixlore.dev>
References: <35451@nixpkgs.nixlore.dev> <35451.rc170657421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35451#discussion_r170664933
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -38,6 +38,13 @@ rec {
>      platform = platforms.aarch64-multiplatform;
>    };
>  
> +  aarch64-android-prebuilt = rec {
> +    config = "aarch64-unknown-linux-android";
> +    arch = "aarch64";
> +    platform = platforms.aarch64-multiplatform;
> +    useAndroidPrebuilt = true;

Any idea where? The `lib.system` infra today currently doesn't offer for such ad-hoc top-level ones. And let's do the same for your `isiPhoneSimulator` too :D.
