From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Mon, 29 Jan 2018 16:18:26 +0000
Message-ID: <34351.rc164481367@nixpkgs.nixlore.dev>
In-Reply-To: <34351.patch.f620b1b693ec@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev> <34351.patch.f620b1b693ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#discussion_r164481367
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -27,8 +35,13 @@
>                         hostPlatform != stdenv.buildPlatform
>  , extraMeta ? {}
>  , hostPlatform
> +
> +# easy overrides to hostPlatform.platform members
> +, autoModules ? hostPlatform.platform.kernelAutoModules

@teto So I have a feeling I'm on the verge of spreading myself too thin, so I'm going to leave reviewing the actual kernel building code to @dezgeg and others.

Happy to comment on the general principle of config though. So *if* `hostPlatform.platform.kernelAutoModules`, etc, are used in multiple packages, we should probably keep them as and *not* allow per-package overrides. But in most (all?) of these cases, that's not the case. Then there's little point of keeping anything in `*Platform` at all.

So, if @dezgeg is OK with it, I'd be happy just making this `autoModules ? hostPlatform.isx86` is something. Or maybe there is a multiple-package-principle here of precise vs multiplatform configurations so we could have `autoModules ? !hostPlatform.preciseConfig`. Again, coordinate with @dezgeg and kernel people who are more up to speed on the specifics of this config me, but I just wanted to articulate the general principle of changes like this as I see it.
