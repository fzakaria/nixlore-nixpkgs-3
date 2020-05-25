From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make Meson aware of include directories and library paths
Date: Mon, 25 May 2020 20:56:41 +0000
Message-ID: <86159.c633714053@nixpkgs.nixlore.dev>
In-Reply-To: <86159@nixpkgs.nixlore.dev>
References: <86159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86159#issuecomment-633714053
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dankegel We are using our own `NIX_LDFLAGS` variable and our compilers are wrapped to support that. I am not actually sure why we do not use regular `LDFLAGS` – perhaps some build tools filter that out but surely they would filter our own environment variable too.

I do not think there is much Meson can do with regards to Nixpkgs support unti we decide which way we want to go:

* Continue using `NIX_LDFLAGS` and patch Meson downstream with the [patch from above](https://github.com/NixOS/nixpkgs/issues/86159#issuecomment-630485591) – not really upstreamable, more of a hack.
* Switch to `LDFLAGS` as you suggest – no patching of meson should be needed but did not test.
* Come up with some other way (e.g. listing the dependency paths in the cross file) – not sure if this has any benefits compared to `LDFLAGS` solution.

Thanks for your work on https://github.com/mesonbuild/meson/pull/7103 by the way.
