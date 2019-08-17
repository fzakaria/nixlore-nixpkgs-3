From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] maintainers: add github user IDs in service to NixOS/rfcs#39
Date: Sat, 17 Aug 2019 18:29:33 +0000
Message-ID: <66361.c522260506@nixpkgs.nixlore.dev>
In-Reply-To: <66361@nixpkgs.nixlore.dev>
References: <66361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66361#issuecomment-522260506
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note I've verified these names by:

1. evaluating the maintainer.nix, and getting the position of each username in the list: https://github.com/grahamc/rfc39/commit/758426b2f814932ec50c7e0946b72fabe5597002#diff-50f329b544176dd430de203797d46d2cR345
2. running git-blame on the maintainer.nix https://github.com/grahamc/rfc39/commit/758426b2f814932ec50c7e0946b72fabe5597002#diff-50f329b544176dd430de203797d46d2cR281
3. finding the commit which modified the line the maintainer is on https://github.com/grahamc/rfc39/commit/758426b2f814932ec50c7e0946b72fabe5597002#diff-50f329b544176dd430de203797d46d2cR137 (plus support for looking "behind" alphabetization and reformats)
4.  fetching the commit from github, where they'll give us the author's github ID (they track it) https://github.com/grahamc/rfc39/commit/758426b2f814932ec50c7e0946b72fabe5597002#diff-50f329b544176dd430de203797d46d2cR205
5. seeing if the author matches the github ID we have: https://github.com/grahamc/rfc39/commit/758426b2f814932ec50c7e0946b72fabe5597002#diff-50f329b544176dd430de203797d46d2cR207-R221
6. only if these match exactly, do we trust their ID is correct and have it added to the maintainer list https://github.com/grahamc/rfc39/commit/758426b2f814932ec50c7e0946b72fabe5597002#diff-40582676543fe253534e493c89a2adf4R68
