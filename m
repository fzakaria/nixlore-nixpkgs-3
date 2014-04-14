From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ignore text-icu tests on Darwin
Date: Mon, 14 Apr 2014 15:05:17 +0000
Message-ID: <2254.c40376045@nixpkgs.nixlore.dev>
In-Reply-To: <2254@nixpkgs.nixlore.dev>
References: <2254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2254#issuecomment-40376045
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual edits to cabal2nix-generated files are lost when the package is updated. It would be best to add the appropriate know-how to cabal2nix's [post-processing](https://github.com/NixOS/cabal2nix/blob/master/src/Cabal2Nix/PostProcess.hs) function.  See line 17 in that file for an example of how that's done.

Once cabal2nix know about this setting, an automatic re-generation process gets that update into the expression in Nixpkgs. (The same process that drops the change if it's not registered in cabal2nix.)
