From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Wed, 12 Mar 2025 11:38:57 +0000
Message-ID: <81418.c2717583520@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-2717583520
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could do something like groups but as I said, I expect the eval time for working backwards from group identifiers on all packages would be pretty slow. We could build out this info in hydra for caching but still pretty painful IMO.
If we were to maintain a list it'd be more like a metapackage likely leveraging `linkFarm` or one of the other nixpkgs trivial builders which can group together files/packages.

You could leverage a lot of the same code used by this package tracker to get the kali list, the nixpkgs name mappings, and throw those packages into a metapackage. IMO it should live in a separate repo 🤷
