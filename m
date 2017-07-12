From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve organization of PHP ecosystem
Date: Wed, 12 Jul 2017 03:23:35 +0000
Message-ID: <24432.c314633897@nixpkgs.nixlore.dev>
In-Reply-To: <24432@nixpkgs.nixlore.dev>
References: <24432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24432#issuecomment-314633897
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg Will your tool support deriving the extension dependencies specified inside the composer.json?

I noticed that installing a PHP extension along with PHP inside a nix-shell, the php doesn't pick up the extension automatically. This is unlike the python infrastructure, where a python package will be picked up automatically by the python interpreter inside a nix-shell instance (but not within a nix-env instance). Is it not possible to use shared libraries as extensions for PHP?

Looking over all the implementations right now, I think it might be a good idea to differentiate "packages" from "extensions". Newbies might get confused when they see "packages", when they really are extensions. PHP/composer "packages" can't actually get bundled into the php interpreter, the developer must supply some form of autoloader.

Therefore I think for building a PHP environment, one should supply an overridden list of extensions which builds the relevant php environment.

There are also php "apps" that are currently under the phpPackages namespace, such as phpcs and my PRed phpcbf. Do these make sense to be under phpPackages, since they are command line executables, and expose nothing to the php interpreter.
