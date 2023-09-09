From: "Arteneko" <Arteneko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup (occ): nextcloud is not installed
Date: Sat, 09 Sep 2023 05:29:32 +0000
Message-ID: <48045.c1712421901@nixpkgs.nixlore.dev>
In-Reply-To: <48045@nixpkgs.nixlore.dev>
References: <48045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48045#issuecomment-1712421901
X-GitHub-Login: Arteneko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your message is perfectly fine, and thanks for your investigation, it may indeed be the cause.
i’m not currently able to work on a patch for this but if it’s still pending once i have more time i’ll look into it

---
/ Artémis (she/her;it/its)

> On 8 Sep 2023, at 20:32, Gabriel Guillou ***@***.***> wrote:
> 
> ﻿
> hello i was confronted with the same problem and after looking i found that it comes from this condition that was added for the same for this bug.
> 
> the if checks for the presence of the config.php file and does the installation that should generate it if it's not present
> 
> the current problem is that if you're using a database other than sqlite, the file is created beforehand to store the database identifiers.
> 
> you'd need to add a condition that also launches the installation if you're using a database manager other than sqlite, and then proves that you've done the installation in a file, so you don't have to do it again every time you run the program
> 
> i apologize in advance i'm a developer but i'm new to nix so i don't know enough about the language to write this algorithm otherwise i would have done it with pleasure
> 
> I also apologize because I don't speak English so I used a translator for this message. I hope it will be perfectly readable.
> 
> link of the lines to modify:
> https://github.com/NixOS/nixpkgs/blob/583e9835a872c1a632369cce352bc7d58f228b3e/nixos/modules/services/web-apps/nextcloud.nix#L307-L312
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you commented.
