From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Tue, 12 Feb 2019 13:14:33 +0000
Message-ID: <53668.c462754124@nixpkgs.nixlore.dev>
In-Reply-To: <53668@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#issuecomment-462754124
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it's weird, but Meson relies heavily on this behaviour and Clang shouldn't be giving impure paths in response to requests anyway — we should patch this out as we patch out other impure references in packages. Would you rather we had a patch to the source? This issue is currently blocking upgrade of nixpkgs at my company.
