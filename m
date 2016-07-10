From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Terraria server service
Date: Sun, 10 Jul 2016 14:41:35 +0000
Message-ID: <16832.c231592422@nixpkgs.nixlore.dev>
In-Reply-To: <16832@nixpkgs.nixlore.dev>
References: <16832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16832#issuecomment-231592422
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit splits `tmux` into multiple outputs. Replacing `pkgs.tmux` with `pkgs.tmux.bin` in the systemd service should work - the `tmux` binary is in the `bin` output and not the fallback `out` output.
