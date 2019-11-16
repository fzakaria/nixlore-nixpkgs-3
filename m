From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Python test driver: Python package and Sphinx docs
Date: Sat, 16 Nov 2019 13:37:19 +0000
Message-ID: <73496.rc347091905@nixpkgs.nixlore.dev>
In-Reply-To: <73496.rc347091609@nixpkgs.nixlore.dev>
References: <73496@nixpkgs.nixlore.dev> <73496.rc347091609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73496#discussion_r347091905
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py b/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py
> @@ -278,9 +290,16 @@ def create_startcommand(args: Dict[str, str]) -> str:
>          return start_command
>  
>      def is_up(self) -> bool:
> +        """Check whether the machine is up and available."""
>          return self.booted and self.connected
>  
>      def log(self, msg: str) -> None:
> +        """Log the given ``msg``.

Yes, it includes the type hints in the function declaration just like you now write them. It won't put them in the Parameters list though.
