From: "joeyh" <joeyh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex missing depend on a specific version of git
Date: Tue, 11 Feb 2014 06:17:24 +0000
Message-ID: <1725.c34729050@nixpkgs.nixlore.dev>
In-Reply-To: <1725@nixpkgs.nixlore.dev>
References: <1725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1725#issuecomment-34729050
X-GitHub-Login: joeyh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peter Simons wrote:

> @joeyh, if you'd ensure that git-annex would call exactly that version of git
> that's been used to configure the build, then you'd avoid the possibility of
> someone having an older version in $PATH and thereby messing up the interaction
> between git-annex and git. That seems like a good idea, no?

I agree it's a good idea from a nix perspective.

I'm less sure from a perspective of being an upstream developer,
since this would stick me with needing to maintain a new requirement
about how git-annex calls programs that's only used by nix.

Hey, have you guys considered adding an ELF section that allows
prepending to PATH? By analogy with how I assume rpath is used by nix.

## 

see shy jo
