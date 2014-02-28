From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: library dependency not found after removal of LD_LBRARY_PATH hack
Date: Fri, 28 Feb 2014 09:43:46 +0000
Message-ID: <1851.c36335126@nixpkgs.nixlore.dev>
In-Reply-To: <1851@nixpkgs.nixlore.dev>
References: <1851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1851#issuecomment-36335126
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need to add a linker flag like `-rpath ${boost}/lib`. This should generally not be necessary in Nix builds because our ld-wrapper script adds -rpath flags automatically.
