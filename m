From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys-withGui: New wrapper derivation with GUI runtime dependencies
Date: Thu, 21 Nov 2019 10:05:04 +0000
Message-ID: <73856.c557011876@nixpkgs.nixlore.dev>
In-Reply-To: <73856@nixpkgs.nixlore.dev>
References: <73856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73856#issuecomment-557011876
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for getting this working!

I think this will need rolling into the yosys package proper to upstream into nixpkgs, perhaps with an `enableGui ? true` option like nextpnr has.

The better approach to overriding `PATH` here would be to patch the source to use absolute Nix store paths to the dependencies instead, but show.cc is [kind of a mess](https://github.com/YosysHQ/yosys/blob/0ac330bb81946081a3ab9ae45ef5aa7122dcb786/passes/cmds/show.cc#L873) so that may not be the most expedient approach.

btw, you pinged a different Emily, but ofborg sorted it out anyway :)
