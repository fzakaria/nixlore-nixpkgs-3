From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Tue, 23 Jun 2020 16:37:26 +0000
Message-ID: <65231.rc444359074@nixpkgs.nixlore.dev>
In-Reply-To: <65231.rc444281096@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.rc444281096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r444359074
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

i think that it would be a good idea to:

- make the buffer size infinite (get that with empty Queue constructor args)
- make the `put` calls blocking, assuming the queue never runs full
- revisit the question if it is really necessary to model the notion of a 100-lines "screen", because it makes a difference for the caller if the "screen buffer" has 1, 10, or 100 screens stored currently. there is no way to get to the "last" screen. wouldn't it suffice to give `wait_for_console_text` semantics that are like "does the serial output match my regex since boot/i called this last time"?
