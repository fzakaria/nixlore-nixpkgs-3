From: "FredeHoey" <FredeHoey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.irony-server needs to be updated to match melpa version (1.3.1)
Date: Sun, 20 Jan 2019 18:03:38 +0000
Message-ID: <54020.c455888288@nixpkgs.nixlore.dev>
In-Reply-To: <54020@nixpkgs.nixlore.dev>
References: <54020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54020#issuecomment-455888288
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further investigation, there's a weird mismatch when acquiring the most recent version from melpa in [`inherit (emacsPackagesNg.melpaStablePackages) irony;`](https://github.com/NixOS/nixpkgs/blob/7ceca3dbbc70bdd84d7e3f4219cf5a5dd31576a4/pkgs/top-level/all-packages.nix#L5102).

The function apparently returns 1.2.0 even though the [most recent version on melpa](https://stable.melpa.org/#/irony) is 1.3.1.. I don't know how deep this issue goes, how to fix it, is way over my head.
