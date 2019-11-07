From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Boot test port fix
Date: Thu, 07 Nov 2019 07:59:58 +0000
Message-ID: <72947.rc343515771@nixpkgs.nixlore.dev>
In-Reply-To: <72947.rc343382979@nixpkgs.nixlore.dev>
References: <72947@nixpkgs.nixlore.dev> <72947.rc343382979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72947#discussion_r343515771
X-GitHub-Login: flokli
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

It's probably escape sequences in general, not just color codes.

We should try to `decode('unicode_escape')` instead of throwing them away - it might be useful to keep them, at least if we want to render colored text in the html output at some point…
