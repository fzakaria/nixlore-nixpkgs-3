From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concatMap: reimplement using foldl'
Date: Wed, 10 Aug 2016 11:49:31 +0000
Message-ID: <17626.c238843590@nixpkgs.nixlore.dev>
In-Reply-To: <17626@nixpkgs.nixlore.dev>
References: <17626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17626#issuecomment-238843590
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar if it wasn't obvious, I think the main benefit of the new `flatten` definition is that it uses `concatLists` which is a builtin and thus can do the concatenation efficiently.  Otherwise the main building block we have is `++` which generally can't be very efficient without some voodoo behind the scenes. Although I could imagine possibly doing reasonably efficient in pure Nix with `builtins.genList` since I think Nix "lists" have efficient indexing.
