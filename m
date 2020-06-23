From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Tue, 23 Jun 2020 15:43:44 +0000
Message-ID: <65231.rc444323655@nixpkgs.nixlore.dev>
In-Reply-To: <65231.rc444274768@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.rc444274768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r444323655
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grub.nix b/nixos/tests/grub.nix
> @@ -0,0 +1,52 @@
> [...]
> +    machine.send_monitor_command("sendkey ret")
> +
> +    with subtest("Valid credentials are accepted"):
> +        machine.wait_for_console_text("Enter username:")
> +        machine.send_chars("alice\n")
> +        machine.wait_for_console_text("Enter password:")
> +        machine.send_chars("supersecret\n\n")
> +        machine.wait_for_console_text("Linux version")

Good idea, I will to it this way.
