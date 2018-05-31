From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS zsh configuration clobbers $PATH in /etc/profile by default
Date: Thu, 31 May 2018 14:01:15 +0000
Message-ID: <41290.c393540004@nixpkgs.nixlore.dev>
In-Reply-To: <41290@nixpkgs.nixlore.dev>
References: <41290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41290#issuecomment-393540004
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you're talking about NixOS rather than Nix. In any case, /etc/profile is executed for login shells, so the previous contents of the environment (if any) should be irrelevant. Indeed, overwriting rather than appending ensures a more predictable environment.
