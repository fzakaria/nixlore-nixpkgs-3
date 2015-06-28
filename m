From: "itcowed" <itcowed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musl missing dynamic-linking
Date: Sun, 28 Jun 2015 15:41:22 +0000
Message-ID: <8543.c116293064@nixpkgs.nixlore.dev>
In-Reply-To: <8543@nixpkgs.nixlore.dev>
References: <8543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8543#issuecomment-116293064
X-GitHub-Login: itcowed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, i was correct initially (i deleted my comment out of fear of lying)

@gitfoxi the output store path is available in the `$out` variable in stdenv build scripts (set by `buildPhase` etc). Even if you set the `builder` argument to stdenv, you can `source $stdenv/setup` and then this variable will be available to you
