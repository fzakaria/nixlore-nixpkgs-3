From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: Add `hpack` to configure phase
Date: Fri, 21 Apr 2017 07:27:29 +0000
Message-ID: <25010.c296106935@nixpkgs.nixlore.dev>
In-Reply-To: <25010@nixpkgs.nixlore.dev>
References: <25010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25010#issuecomment-296106935
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, the number of Nixpkgs builds that need to run `hpack` to generate a Cabal file is zero, exactly, therefore I don't see a compelling reason to add `hpack` as an unconditional dependency to the generic builder -- which would trigger a complete re-build of all packages every time an update comes out. 
Adding a combinator function that implements the changes from https://github.com/NixOS/nixpkgs/issues/25010#issuecomment-295045504 seems like a good idea, though. I also believe that adding support for `hpack` in the way @shlevy suggested above would be fine.
