From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Tue, 23 Jun 2020 14:31:20 +0000
Message-ID: <65231.rc444270233@nixpkgs.nixlore.dev>
In-Reply-To: <65231.patch.b520055df6c9@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.patch.b520055df6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r444270233
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -738,10 +759,19 @@ def create_socket(path: str) -> socket.socket:
>          self.monitor, _ = self.monitor_socket.accept()
>          self.shell, _ = self.shell_socket.accept()
>  
> +        # Store last serial console lines for use
> +        # of wait_for_console_text
> +        self.last_lines: Queue = Queue(maxsize=1000)

Initializing this queue with a finite buffer brings the risk that this might make the script block (we had that already once). When we make the buffer size infinite, the risk that it gets too large is negligible.

reference: https://docs.python.org/3/library/queue.html#queue.Queue

edit: sry didn't see that you are filling it with non-blocking manner. i think the buffer can get really really large before we get any problems, so we should not limit it prematurely.
