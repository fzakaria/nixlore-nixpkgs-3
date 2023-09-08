From: "Pikatsuto" <Pikatsuto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup (occ): nextcloud is not installed
Date: Fri, 08 Sep 2023 18:32:33 +0000
Message-ID: <48045.c1712074391@nixpkgs.nixlore.dev>
In-Reply-To: <48045@nixpkgs.nixlore.dev>
References: <48045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48045#issuecomment-1712074391
X-GitHub-Login: Pikatsuto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello i was confronted with the same problem and after looking i found that it comes from this condition that was added for the same for this bug.

the if checks for the presence of the config.php file and does the installation that should generate it if it's not present

the current problem is that if you're using a database other than sqlite, the file is created beforehand to store the database identifiers.

you'd need to add a condition that also launches the installation if you're using a database manager other than sqlite, and then proves that you've done the installation in a file, so you don't have to do it again every time you run the program

i apologize in advance i'm a developer but i'm new to nix so i don't know enough about the language to write this algorithm otherwise i would have done it with pleasure

I also apologize because I don't speak English so I used a translator for this message. I hope it will be perfectly readable.

link of the lines to modify:
https://github.com/NixOS/nixpkgs/blob/583e9835a872c1a632369cce352bc7d58f228b3e/nixos/modules/services/web-apps/nextcloud.nix#L307-L312
