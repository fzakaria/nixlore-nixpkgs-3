From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add phoebus
Date: Tue, 12 Jan 2016 18:58:05 +0000
Message-ID: <11301.c171015536@nixpkgs.nixlore.dev>
In-Reply-To: <11301@nixpkgs.nixlore.dev>
References: <11301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11301#issuecomment-171015536
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I want current Dwarf Fortress maintainers to look over my PR first before breaking everything ~_^. Still, if you want to do this atop my branch, one possible way would be to add the theme as another package in `dwarf-fortress-packages` and add `theme ? null` argument to `dwarf-fortress` (the wrapper). Theme derivation would (I imagine) consist of `data` and maybe `raw` subdirectories (inside `$out`), so we can support it by symlinking everything from the theme derivation (see `dwarf-fortress-init.in`) after the actual Dwarf Fortress is symlinked, in the same fashion.
