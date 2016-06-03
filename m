From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail [Error: the sandbox is not setuid root]
Date: Fri, 03 Jun 2016 22:57:21 +0000
Message-ID: <15970.c223714080@nixpkgs.nixlore.dev>
In-Reply-To: <15970@nixpkgs.nixlore.dev>
References: <15970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15970#issuecomment-223714080
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix store cannot contain setuid binaries, so you need to set

``` nix
let # syntax highlighting
security.setuidPrograms = [ "firejail" ];
```

in your `configuration.nix`, to generate a setuid wrapper for it.
