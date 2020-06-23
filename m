From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Tue, 23 Jun 2020 14:38:17 +0000
Message-ID: <65231.rc444275862@nixpkgs.nixlore.dev>
In-Reply-To: <65231.patch.b520055df6c9@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.patch.b520055df6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r444275862
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -675,6 +676,26 @@ def screen_matches(last: bool) -> bool:
>          with self.nested("waiting for {} to appear on screen".format(regex)):
>              retry(screen_matches)
>  
> +    def wait_for_console_text(self, regex: str) -> None:

can you please document this and the OCR-using function in a way that the user understands that both basically do the same but also both exist for good reasons?
