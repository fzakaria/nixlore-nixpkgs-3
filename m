From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver: add mypy support
Date: Fri, 08 Nov 2019 14:31:06 +0000
Message-ID: <73033.rc344199655@nixpkgs.nixlore.dev>
In-Reply-To: <73033.patch.03e6ca15e205@nixpkgs.nixlore.dev>
References: <73033@nixpkgs.nixlore.dev> <73033.patch.03e6ca15e205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73033#discussion_r344199655
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -544,30 +552,30 @@ def get_screen_text(self):
> [...]
>                  return ret.stdout.decode("utf-8")
>  
> -    def wait_for_text(self, regex):
> -        def screen_matches(last):
> +    def wait_for_text(self, regex: str) -> None:
> +        def screen_matches(last: bool) -> bool:
>              text = self.get_screen_text()
>              m = re.search(regex, text)

maybe bring the correct type forward, so `m = bool(re.search(regex, text))` instead of the `return m is not None`
