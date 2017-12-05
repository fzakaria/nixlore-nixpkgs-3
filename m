From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 05 Dec 2017 03:40:32 +0000
Message-ID: <24986.c349185804@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-349185804
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I misread `/usr/share/hunspell` as `/usr/bin/hunspell` and wanted to change it to just the program name so it would be looked up on `PATH`. Since that is actually a path to the dictionaries, we want to use paths where the dictionaries will be installed to, like `/var/run/current-system/sw/share/hunspell/` and `/home/username/.nix-profile/share/hunspell`. Or we could ignore the `hunspell` class, relying on the `hunspell_cmd` which works seamlessly with `hunspellWithDicts` installed on the system path; though, I did not find out how is the spell-checker supposed to work in onboard or how to switch the backend.
