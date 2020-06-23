From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Tue, 23 Jun 2020 15:47:30 +0000
Message-ID: <65231.rc444326239@nixpkgs.nixlore.dev>
In-Reply-To: <65231.rc444279532@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.rc444279532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r444326239
X-GitHub-Login: rnhmjoj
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

That's correct. Do you think it's too verbose? I copied the approach of `wait_for_text` but it may not really appropriate in this case.
