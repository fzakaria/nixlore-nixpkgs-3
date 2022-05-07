From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Sat, 07 May 2022 17:01:11 +0000
Message-ID: <87909.c1120241422@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1120241422
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, only builds failing now are `tarball` and `webkit-gtk` (seems to be a timeout). I think it'd be a good idea to wrap the prefixed compilers before we merge this - I don't like the idea of having broken compilers on the PATH, and it seems unlikely that `cdparanoia` would be the only thing broken here.
