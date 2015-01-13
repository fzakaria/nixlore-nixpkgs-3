From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Tue, 13 Jan 2015 21:20:26 +0000
Message-ID: <5246.c69822275@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-69822275
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed bugs with supervisord and docker. Assertions are now handled properly(and better) and not dependant on nixos assertions.

You can test now with going to `services/process-managers/supervisord` and running:

```
nix-build default.nix --argstr configuration $PWD/test.nix --show-trace --argstr name test
```

This will create configuration and supervisord wrapper scripts in bin directory:

```
test-start-services
test-control-services
test-stop-services
```

You can do the same with docker+fig by going to `services/process-managers/docker` and running:

```
nix-build fig.nix --argstr configuration $PWD/test.nix --show-trace --argstr name test
```

To run: `fig -f result up`
