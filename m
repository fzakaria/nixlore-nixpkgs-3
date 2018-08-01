From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs tarball: using ag alias breaks eval-release.nix check
Date: Wed, 01 Aug 2018 14:52:30 +0000
Message-ID: <44299.c409603095@nixpkgs.nixlore.dev>
In-Reply-To: <44299@nixpkgs.nixlore.dev>
References: <44299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44299#issuecomment-409603095
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this was intentional. The relevant config is allowAliases: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix#L19. My opinion is that it's fine to use aliases /outside/ of Nixpkgs but inside we should always refer to the real name. The hope is that all of them are pretty straightforward to fix - but it looks like OfBorg is not yet catching them for some reason? Perhaps it was just an older PR.
