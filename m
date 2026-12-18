From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve.mkDerivation: export the correct overrideAttrs
Date: Fri, 18 Dec 2026 21:56:28 +0000
Message-ID: <603305.c7854442454@nixpkgs.nixlore.dev>
In-Reply-To: <603305@nixpkgs.nixlore.dev>
References: <603305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603305#issuecomment-7854442454
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218215628.JyWriCQzj782rmn8xW7b_C3UeedU8OHCLC4Ys9syfVQ@z>

@tejing1 Could use your thoughts on something.

This won't work as-is because overriding would just expose the unresholved copy. I think I know how to fix it (replace overrideAttrs with a function that calls unresholved.overrideAttrs and then also resholves it), but I've hesitated because of a design question around the right way to support overriding both the inner and outer drvs (and how to deal with any breaking changes).

The most obvious options to me are:
1. keep the `overrideAttrs` name like everyone expects and depend on people who need it to figure out that the first override affects the inner drv but that ~chaining on a second will affect the outer drv. As pihole illustrates, this is a breaking change. I'm not sure if there's precedent here.
2. explicitly name distinct `override(Inner|Unresholved)Attrs` and `override(Outer|Resholved)Attrs` functions and either make plain `overrideAttrs` an error or point it at one of these. We might be able to avoid the breaking change if `overrideAttrs` points at the outer drv (but I do think that's what fewer people expect and causes more ongoing confusion).
