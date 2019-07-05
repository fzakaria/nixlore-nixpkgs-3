From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 21:59:25 +0000
Message-ID: <64319.c508869882@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-508869882
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh you're right, this problem existed before that change.

I'm not sure...we definitely don't want `cling` bringing its own special versions of `clang` and `llvm` stuff along with it. 

Furthermore, the output currently contains other folders like `include` and `lib`. I'm not sure if any of these pose pollution concerns as well (I don't use NixOS).

But for all I know the `cling` binary expects to find some of those other binaries/includes/libraries.

What do you think about creating another derivation that wraps this one and only outputs `bin/cling`? That's the only solution I can think of.
