From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Tue, 23 Jun 2020 14:45:06 +0000
Message-ID: <65231.rc444281096@nixpkgs.nixlore.dev>
In-Reply-To: <65231.patch.b520055df6c9@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.patch.b520055df6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r444281096
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -738,10 +759,19 @@ def create_socket(path: str) -> socket.socket:
> [...]
> +
>          def process_serial_output() -> None:
>              for _line in self.process.stdout:
>                  # Ignore undecodable bytes that may occur in boot menus
>                  line = _line.decode(errors="ignore").replace("\r", "").rstrip()
> +                try:
> +                    self.last_lines.put(line, block=False)
> +                except queue.Full:

i would rather see first that we really have the problem that some test fails because it goes OOM or gets too slow processing serial output, before we begin dealing with silently failing tests because we drop serial lines without further notice because a small 1000-line buffer overruns.
