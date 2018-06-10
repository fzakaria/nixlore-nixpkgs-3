From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsx2: GS plugin failed to open
Date: Sun, 10 Jun 2018 20:14:06 +0000
Message-ID: <40834.c396078642@nixpkgs.nixlore.dev>
In-Reply-To: <40834@nixpkgs.nixlore.dev>
References: <40834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40834#issuecomment-396078642
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @va1entin,

every time PCSX2 is updated its path will change (due how nix works). That is why it won't be able to find its libraries. It seems that it has corrected the error for you. The wrong path above is different from the one used below, that's why the path chosen below exists.

You can change the base path to something that won't change due updates. Depending on how you've installed the program you can locate it somewhere here:

- /home/USER/.nix-profile/lib/pcsx2
- /run/current-system/sw/lib/pcsx2

Besides that, does it finally work for you?
