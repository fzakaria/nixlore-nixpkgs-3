From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why do we need a shebang in nix-prefetch-git?
Date: Fri, 27 Nov 2015 12:56:17 +0000
Message-ID: <11284.c160134012@nixpkgs.nixlore.dev>
In-Reply-To: <11284@nixpkgs.nixlore.dev>
References: <11284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11284#issuecomment-160134012
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still seems like an impurity we could get rid of to me. If we want the shebang so we can execute it as stand-alone thing, why not have two versions? One without shebang which would use the bash provided by the build-env and this is the version that would be used by fetchgit and another with shebang that user could call wherever which would probably in turn just call shebang-less version.
