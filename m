From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Pleasant Ruby support
Date: Fri, 08 Aug 2014 18:28:32 +0000
Message-ID: <3491.c51640152@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491#issuecomment-51640152
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, 84e980a imports `patches.nix`. When I first opened this PR, I was just having nix-bundle use name shadowing to use gems that are defined in nixpkgs. The problem is that the ones defined in nixpkgs will then override your gem definitions, which means you can end up with the wrong gem version through no fault of your own.

This way the patches are included by-name. If a patch happens to be incorrect, you can add the `dontPatch` attribute to the gem.
