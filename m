From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve organization of PHP ecosystem
Date: Tue, 11 Jul 2017 14:15:28 +0000
Message-ID: <24432.c314457707@nixpkgs.nixlore.dev>
In-Reply-To: <24432@nixpkgs.nixlore.dev>
References: <24432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24432#issuecomment-314457707
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some sort of easy way to install new extensions for the current method of integrating nix with php? It appears that there's some sort of flag configuration on the interpreter default.nix. Perhaps overriding it and adding paths to the new extensions can work?

Installing extensions and installing packages are slightly different. I think installing extensions may need to work like how we need to build a new python environment with packages by overriding the `extraLibs` property, while php packages are generally loaded project specific similar to npm. But unlike node, there's no global package loader part of the language specification, instead the community settled around "autoloader" variants, one of which is the composer autoloader, but there are other ones available too.
