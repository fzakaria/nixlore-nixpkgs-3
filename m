From: "hhomar" <hhomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build simple Go program that makes use of C bindings
Date: Sat, 22 Jul 2017 18:37:35 +0000
Message-ID: <25959.c317202151@nixpkgs.nixlore.dev>
In-Reply-To: <25959@nixpkgs.nixlore.dev>
References: <25959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25959#issuecomment-317202151
X-GitHub-Login: hhomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem adding seccomp support to the docker package. It's caused by the -O2 optimization flag which is being added by the fortify hardening flag.

A possible fix would be to add hardeningDisable = [ "fortify" ]; to the buildGoPackage.
