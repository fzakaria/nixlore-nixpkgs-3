From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stripping in stdenv should not ignore errors
Date: Sat, 09 Apr 2016 17:09:27 +0000
Message-ID: <5447.c207818571@nixpkgs.nixlore.dev>
In-Reply-To: <5447@nixpkgs.nixlore.dev>
References: <5447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5447#issuecomment-207818571
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the issue here is that it would also add a lot of work for the packager to specify which programs should be strippable or not right ? I'm not even sure if we have a framework to list all the executables and libraries that a package is supposed to produce.

Stopping to ignore failures on strip is just a matter of removing `|| true` at the end of that line: https://github.com/NixOS/nixpkgs/blob/2def8e74990d89bd91b8943c00110027a1f5fafa/pkgs/build-support/setup-hooks/strip.sh#L33
