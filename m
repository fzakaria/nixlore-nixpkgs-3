From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: Matlab
Date: Wed, 13 Nov 2019 08:48:14 +0000
Message-ID: <56887.c553300665@nixpkgs.nixlore.dev>
In-Reply-To: <56887@nixpkgs.nixlore.dev>
References: <56887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56887#issuecomment-553300665
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several problems with Matlab:
* It needs to run an installer that pulls content online (won't work in a sandboxed derivation)
* An activation key or login credentials are required during the installation (that makes the derivation impure).
* Depending on which toolboxes are installed you may need different dependencies. Given the amount of toolboxes available makes it a very complex issue.

I am using an installed and activated version, that [lives outside the nix store](https://github.com/markuskowa/NixOS-QChem/blob/master/matlab/default.nix). This method works for me but is not a viable solution for inclusion in nixpkgs.
