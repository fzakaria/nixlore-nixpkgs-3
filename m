From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux bootstrap tools: Use same derivation whether cross compiling or not
Date: Tue, 27 Jun 2017 20:11:03 +0000
Message-ID: <26883.c311471079@nixpkgs.nixlore.dev>
In-Reply-To: <26883@nixpkgs.nixlore.dev>
References: <26883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26883#issuecomment-311471079
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Ah, that is because without `call-package`, the derivations aren't spliced with `buildDrv` and `crossDrv` so I need to use `buildPackages.foobar`.

Also, I realized from the fact that `glibc` wasn't cached that I also had was comparing the wrong target platforms too. The stdenv targets the platform it runs on, so `target == host` always. My `target != host` check should instead be `host != build` checks.
