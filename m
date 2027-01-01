From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box86: Migrate to by-name, modernize
Date: Fri, 01 Jan 2027 20:51:28 +0000
Message-ID: <610247.rc5118838165@nixpkgs.nixlore.dev>
In-Reply-To: <610247.rc5118729774@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev> <610247.rc5118729774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247#discussion_r5118838165
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101205128.cPc3X322c_lujFhJ7CF0oVfS07lLjQCoKxFd2-LC778@z>

> diff --git a/pkgs/applications/emulators/box86/default.nix b/pkgs/applications/emulators/box86/default.nix
> @@ -7,12 +7,11 @@
> [...]
> +  hello,
> +  pkgsCross,
> +  hello-x86_32 ? if stdenv.hostPlatform.isx86_32 then hello else pkgsCross.gnu32.hello,
>  }:
>  
> -# Currently only supported on specific archs
> -assert withDynarec -> stdenv.hostPlatform.isAarch32;
> -

Yes, sorry.

---

Actually… What's the reason for dropping this? It makes the installCheckPhase fail if you enable `withDynarec` for a non-ARM target, because the only backend currently supported for it is ARM-only, so there ends up being no implementation. So flipping `withDynarec` ends up doing nothing, which I feel is bad UX.

(compare to `box64`, which has multiple dynarec backends, and needs to set different architecture-specific variables if dynarec is requested)

I guess for now, if we don't want the assertion, it'd be acceptable to drop the `stdenv.hostPlatform.isAarch` part of the check for `ARM_DYNAREC` and let the build actually blow up on doing ARM things?
