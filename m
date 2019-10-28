From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Mon, 28 Oct 2019 14:39:22 +0000
Message-ID: <71684.rc339600108@nixpkgs.nixlore.dev>
In-Reply-To: <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r339600108
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -0,0 +1,680 @@
> [...]
> +    'J': 'shift-j', 'W': 'shift-w',  '.': '0x34', '>': 'shift-0x34',
> +    'K': 'shift-k', 'X': 'shift-x',  '/': '0x35', '?': 'shift-0x35',
> +    'L': 'shift-l', 'Y': 'shift-y',  ' ': 'spc',
> +    'M': 'shift-m', 'Z': 'shift-z', '\n': 'ret',
> +    '!': 'shift-0x02', '@': 'shift-0x03', '#': 'shift-0x04', '$': 'shift-0x05',
> +    '%': 'shift-0x06', '^': 'shift-0x07', '&': 'shift-0x08', '*': 'shift-0x09',
> +    '(': 'shift-0x0A', ')': 'shift-0x0B',
> +    }

did you run this through a linter? Mine complained about the closing bracket not matching indentation of the opening bracket"s line.

In general, we should just always lint before copying in `testing-python.nix`.
