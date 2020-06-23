From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Tue, 23 Jun 2020 15:50:14 +0000
Message-ID: <65231.rc444328175@nixpkgs.nixlore.dev>
In-Reply-To: <65231.rc444281096@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.rc444281096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r444328175
X-GitHub-Login: rnhmjoj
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

Sorry, I don't understand what you're asking here. Do you want this operation to be blocking or are you proposing to increase the buffer size (as above)?
