From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Biber shebang error
Date: Fri, 17 May 2019 03:38:49 +0000
Message-ID: <61520.c493307726@nixpkgs.nixlore.dev>
In-Reply-To: <61520@nixpkgs.nixlore.dev>
References: <61520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61520#issuecomment-493307726
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tracking this down!  I think we can modify the perl builder to address this:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/perl-modules/generic/default.nix#L39

by adding perl to buildInputs. I'm hoping that perl is the only thing effected...
