From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why do we need a shebang in nix-prefetch-git?
Date: Fri, 27 Nov 2015 14:50:09 +0000
Message-ID: <11284.c160153813@nixpkgs.nixlore.dev>
In-Reply-To: <11284@nixpkgs.nixlore.dev>
References: <11284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11284#issuecomment-160153813
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see what impurity you refer to. When that the generic builder's `fixup` hook is done with that script, the `/usr/bin/env bash` construct will have been replaced by a straight `bash` shebang with a complete path and everything.

Generally speaking, I don't understand where the notion comes from that bash scripts could be executed without a shebang in the first place. Do you have a resource that explains this phenomenon? When users install the `nix-prefetch-script` package, I'm pretty sure that they'll be surprised to find that they have to execute the provided binaries by calling `bash /some/path/nix-prefetch-git`.
