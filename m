From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consoletools: copy utils to bin
Date: Fri, 29 Apr 2016 02:59:00 +0000
Message-ID: <15050.c215616133@nixpkgs.nixlore.dev>
In-Reply-To: <15050@nixpkgs.nixlore.dev>
References: <15050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15050#issuecomment-215616133
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I just looked a bit closer and my suggestion is all wrong, as it would copy the source files into bin as well.

The actual problem is that `make install` puts things into `$out/usr/local`; overriding the entire `installPhase` is no good here.
