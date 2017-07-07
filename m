From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nonexistent directories in PATH
Date: Fri, 07 Jul 2017 13:09:44 +0000
Message-ID: <27195.c313676294@nixpkgs.nixlore.dev>
In-Reply-To: <27195@nixpkgs.nixlore.dev>
References: <27195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27195#issuecomment-313676294
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope, unless your definition of "recently" stretches to 2006

That's strange, I believe it started to appear since fish 2.3.0.

> Which script is responsible for getting the paths into fish?
> Why does it set them unconditionally?

I believe the source is nixos/modules/programs/environment.nix.
The file itself says the options should be moved in more appropriate places.

The environment file is then sourced using foreign-environment in nixos/modules/programs/fish.nix
(`fenv source ${config.system.build.setEnvironment}`)
