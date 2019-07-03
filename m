From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lsb-release: Fix/replace with a custom Bash script
Date: Wed, 03 Jul 2019 20:47:55 +0000
Message-ID: <64258.c508249386@nixpkgs.nixlore.dev>
In-Reply-To: <64258@nixpkgs.nixlore.dev>
References: <64258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64258#issuecomment-508249386
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This script has an additional newline at the end of the output.

That also tricked me but this is due to the configuration of `nix-shell`, which prints an additional newline after each command (if you pipe to vim, xxd, etc. there's only one newline like on Debian, etc.).
Not sure where this is configured.

But I just noticed that the script from Debian prints `No LSB modules are available.` to stderr, I'll change that in the next commit.

Thanks for pasting the outputs on other operating systems, that's really helpful :) (I only compared it to the output on Debian stretch)
