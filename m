From: "ezyang" <ezyang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell deps that use backpack get mangled
Date: Sun, 13 May 2018 03:19:08 +0000
Message-ID: <40128.c388598105@nixpkgs.nixlore.dev>
In-Reply-To: <40128@nixpkgs.nixlore.dev>
References: <40128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40128#issuecomment-388598105
X-GitHub-Login: ezyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the path `/nix/store/ah79awgrjc75c68nn6gp32v4a9qli7mn-primitive-containers-0.1.0.0/lib/ghc-8.4.1/primitive-containers-0.1.0.0/Map.hi` definitely looks like clobbering; it really needs to have the Backpack ID (which Cabal should have generated in the folder structure) here.

I am not too familiar with Nix. Does anyone here know / know who would know how Nix supports convenience libraries (without Backpack) and, if it does, how it manages installing them into the nix store?
