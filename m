From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Boot test port fix
Date: Thu, 07 Nov 2019 08:56:54 +0000
Message-ID: <72947.rc343535971@nixpkgs.nixlore.dev>
In-Reply-To: <72947.rc343382979@nixpkgs.nixlore.dev>
References: <72947@nixpkgs.nixlore.dev> <72947.rc343382979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72947#discussion_r343535971
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -597,7 +597,7 @@ def create_socket(path):
>  
>          def process_serial_output():
>              for line in self.process.stdout:
> -                line = line.decode().replace("\r", "").rstrip()
> +                line = line.decode(errors="ignore").replace("\r", "").rstrip()

Ok the boot menu messages are colored but the colors were not the actual problem. you see colors in the terminal when you run the boot tests with the current patch set.

But let me see what i can do with `unicode_escape`, i did not know about it.
