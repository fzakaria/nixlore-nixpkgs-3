From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: improve our downstream patch situation
Date: Tue, 29 Sep 2020 22:07:03 +0000
Message-ID: <80038.c701017681@nixpkgs.nixlore.dev>
In-Reply-To: <80038@nixpkgs.nixlore.dev>
References: <80038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80038#issuecomment-701017681
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lack of tests and documentation on this makes me wonder whether it's really widely used, and whether we shouldn't just drop it…

> nix-env doesn't have activation scripts right?

No, but NixOS could provide some glue code activation script symlinking things from the system profile to `/run/…`, so we could remove that path from inside systemd.
