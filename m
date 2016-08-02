From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell generic-builder: clean before configuring.
Date: Tue, 02 Aug 2016 08:47:30 +0000
Message-ID: <17439.c236842795@nixpkgs.nixlore.dev>
In-Reply-To: <17439@nixpkgs.nixlore.dev>
References: <17439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17439#issuecomment-236842795
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think that this belongs into the generic builder. A better way is to use `builtins.filterSource (path: _: baseNameOf path != "dist" <old value of src>` for `src` for your nix expression. This has two added benefits:
- nix will not rebuild if anything in dist changes
- nix will not copy dist to the store (dist can often be quite large, so this saves a lot of time)
