From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntp-4.2.8p9 fails to build against libressl
Date: Fri, 02 Dec 2016 02:44:41 +0000
Message-ID: <20843.c264359234@nixpkgs.nixlore.dev>
In-Reply-To: <20843@nixpkgs.nixlore.dev>
References: <20843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20843#issuecomment-264359234
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do something like
```sh
nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz '<nixpkgs/nixos>' -I nixos-config=/path/to/configuration.nix -A system
```
to be sure that you're building against current master.
