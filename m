From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: SHELL being prepended to makeFlags everytime buildPhase is called
Date: Fri, 21 Jul 2017 16:57:55 +0000
Message-ID: <27533.c317055456@nixpkgs.nixlore.dev>
In-Reply-To: <27533@nixpkgs.nixlore.dev>
References: <27533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27533#issuecomment-317055456
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPhase` *is* the function that abstracts the call to `make`. So adding another function to call make seems overkill.

Moving the initialisation out of `buildPhase` seems fine to me (and changed to use `makeFlagsArray` while we're at it).
