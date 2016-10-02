From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus does not work with any toolkit
Date: Sun, 02 Oct 2016 01:03:32 +0000
Message-ID: <19134.c250947280@nixpkgs.nixlore.dev>
In-Reply-To: <19134@nixpkgs.nixlore.dev>
References: <19134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19134#issuecomment-250947280
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current command to start ibus already include `--cache=refresh`, could it be that an ibus-daemon process is already present so the command gets ignored?

In that case, adding `--replace` to the [autostart](https://github.com/NixOS/nixpkgs/blob/caac16a924560abcc8e56a413963caf608776c26/nixos/modules/i18n/input-method/ibus.nix#L20) command to force the restart of the daemon might help.
