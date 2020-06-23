From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Tue, 23 Jun 2020 15:43:21 +0000
Message-ID: <65231.rc444323438@nixpkgs.nixlore.dev>
In-Reply-To: <65231.rc444270233@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.rc444270233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r444323438
X-GitHub-Login: rnhmjoj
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

Well, this is intended to store a few "screens", which are approximately 100 lines each. 1000 lines are 10 "screens", which is already quite a lot if you are waiting for something to appear, and you have to consider that `wait_for_console_text` is constantly reading lines. What value do you propose?
