From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: introduce a patches file in <pkg>/nix-support/
Date: Fri, 22 Nov 2019 09:42:27 +0000
Message-ID: <61974.c557463857@nixpkgs.nixlore.dev>
In-Reply-To: <61974@nixpkgs.nixlore.dev>
References: <61974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61974#issuecomment-557463857
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been following the discussion on pure evaluation but my gut feeling tells me that the idea of adding structured metadata to the output is a good idea. This is also something that the Python community in their packaging has been banging their heads on and they're moving towards structured, static metadata attached to package releases instead of having to evaluate (untrusted) Python code in some location. Obviously Nix is in a better spot here, but still, my intuition tells me that this might become an ever-repeating corner case issue so I'd be in favor of computing static metadata and attaching that to the output.

The format ($out/nix-support) might need to be thought of a little bit more: Who manages that namespace? Should we use multiple files or a single file? Is the intended consumer better served using a structured format like JSON?

We might want to start with something like what we have now and then deprecate or evolve the format later (adding a version identifier early on could be helpful for consumers).

One specific note on this patch: AFAICT this only includes the metadata on the dev output, but IMHO those should be present in all outputs.
