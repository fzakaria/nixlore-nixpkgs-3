From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskell generic-builder: Use strictDeps always, take II
Date: Thu, 19 Jul 2018 10:01:12 +0000
Message-ID: <43498.c406223868@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498#issuecomment-406223868
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason strictDeps = false causes doubled flags is a consequence of the new cross compilation infrastructure.

Well yes, that is the exact bug that needs fixing. Just make it do the same thing as the old code did in the native compilation case, no?

>  but you can see some of how it works in setup.sh: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L497-L506.

That's just the code for computing `PATH`, nothing that affects CFLAGS / LDFLAGS as far as I can see.
