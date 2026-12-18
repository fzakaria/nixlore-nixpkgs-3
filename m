From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve.mkDerivation: export the correct overrideAttrs
Date: Fri, 18 Dec 2026 22:40:43 +0000
Message-ID: <603305.c7855381062@nixpkgs.nixlore.dev>
In-Reply-To: <603305@nixpkgs.nixlore.dev>
References: <603305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603305#issuecomment-7855381062
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This won't work as-is because overriding would just expose the unresholved copy.

Oh. I just tested it, and you're right. I was under the impression that `lib.extendMkDerivation` handled the re-invocation of `transformDrv` for you... and an admittedly slapdash test I did before submitting this seemed to confirm that. What's the point of `transformDrv` being an argument to `lib.extendMkDerivation` then, rather than just calling it on the result? Well anyway, that means this isn't the simple-ish fix I imagined it to be.

Honestly, the more I think about it, the more this seems like it's obviously a bug in `lib.extendMkDerivation`. It offers a functionality (`transformDrv`) that fundamentally breaks `overrideAttrs` if used... when the whole point of the function is to preserve `overrideAttrs` functionality in custom builders. I notice that the only users of `transformDrv` in nixpkgs are python, chicken, and resholve... is this now the only reason we still need to use `overridePythonAttrs` rather than `overrideAttrs` on python packages?

> keep the overrideAttrs name like everyone expects and depend on people who need it to figure out that the first override affects the inner drv but that ~chaining on a second will affect the outer drv. As pihole illustrates, this is a breaking change. I'm not sure if there's precedent here.

Sounds like a bad idea. Overrides *should* produce the "same" thing aside from the specified changes. Including how further override calls will affect the object. In general, it's not reasonable to expect code to be structured such that the number of total override calls is well understood.

> explicitly name distinct override(Inner|Unresholved)Attrs and override(Outer|Resholved)Attrs functions and either make plain overrideAttrs an error or point it at one of these. We might be able to avoid the breaking change if overrideAttrs points at the outer drv (but I do think that's what fewer people expect and causes more ongoing confusion).

I guess this is the way to go, and I don't think avoiding the breaking change is worth keeping the unintuitive behavior.

For reference, I ran into this because I wanted to override the `src` on `pkgs.nix-direnv` to get a fix for an annoying bug, and found I *couldn't*. I've since found another workaround for the problem, but it illustrates that `.overrideAttrs` is normally, and should be, the thing you reach for when you want to modify "the arguments you see in the package.nix".
