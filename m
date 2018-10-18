From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pkgs.nixos function
Date: Thu, 18 Oct 2018 12:39:05 +0000
Message-ID: <32422.c430992527@nixpkgs.nixlore.dev>
In-Reply-To: <32422@nixpkgs.nixlore.dev>
References: <32422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32422#issuecomment-430992527
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann `config.system.build` is where all the 'outputs' were as far as I could tell. What you can do is add your own option, such as `system.build.kernelParams` that simply re-exports `boot.kernelParams`.
That could probably be upstreamed as well.

Alternatively, we could make `nixos` return `config.system.build // { inherit config}`, but that might be confusing. So I'm not convinced yet that is the right approach, unless we need to access more than just this one option.

I would like to see your module use the `nixos` function, because that will make your module work when `system /= builtins.currentSystem` and it will save a Nixpkgs fixpoint computation and preserve overlays.
