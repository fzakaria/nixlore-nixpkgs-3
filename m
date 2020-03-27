From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/testing: test-driver for mypy 0.770
Date: Fri, 27 Mar 2020 07:36:33 +0000
Message-ID: <83471.rc399080630@nixpkgs.nixlore.dev>
In-Reply-To: <83471.patch.babd58e11c10@nixpkgs.nixlore.dev>
References: <83471@nixpkgs.nixlore.dev> <83471.patch.babd58e11c10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83471#discussion_r399080630
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -739,11 +742,12 @@ def create_socket(path: str) -> socket.socket:
> [...]
>  
>          def process_serial_output() -> None:
> -            for _line in self.process.stdout:
> -                # Ignore undecodable bytes that may occur in boot menus
> -                line = _line.decode(errors="ignore").replace("\r", "").rstrip()
> -                eprint("{} # {}".format(self.name, line))
> -                self.logger.enqueue({"msg": line, "machine": self.name})
> +            if self.process.stdout:

same here. if this is `None`, we are in trouble, so asserting this would be fine.
