From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Tue, 23 Jun 2020 15:45:58 +0000
Message-ID: <65231.rc444325152@nixpkgs.nixlore.dev>
In-Reply-To: <65231.rc444275862@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.rc444275862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r444325152
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -675,6 +676,26 @@ def screen_matches(last: bool) -> bool:
>          with self.nested("waiting for {} to appear on screen".format(regex)):
>              retry(screen_matches)
>  
> +    def wait_for_console_text(self, regex: str) -> None:

I added a small description in `writing-nixos-test.xml`, should I add a comment in the script or document it somewhere else?
