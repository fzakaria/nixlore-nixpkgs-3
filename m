From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Tue, 23 Jun 2020 14:43:02 +0000
Message-ID: <65231.rc444279532@nixpkgs.nixlore.dev>
In-Reply-To: <65231.patch.b520055df6c9@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.patch.b520055df6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r444279532
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -675,6 +676,26 @@ def screen_matches(last: bool) -> bool:
> [...]
> +            if matches is not None:
> +                return
> +            screen.append(line)
> +            if len(screen) == 100:
> +                text = "\n> ".join(screen)
> +                screen = []
> +                self.log(
> +                    "Last attempt failed. Text was:\n===\n> {}\n===\n".format(text)

assuming i have 1000 lines in the buffer, this would fill 10 screens. if i excpect my keyword to reside very late in one of the last 1000 lines, then i will get 9 log lines that say "last attempt failed", although i would not consider this an error. Or am i completely off here?
