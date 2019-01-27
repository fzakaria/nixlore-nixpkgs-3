From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv can't run installers
Date: Sun, 27 Jan 2019 11:04:26 +0000
Message-ID: <54647.c457908187@nixpkgs.nixlore.dev>
In-Reply-To: <54647@nixpkgs.nixlore.dev>
References: <54647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54647#issuecomment-457908187
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildFHSUserEnv` can run installers, a la carte, if you consider software installers to be a kind of archive to be unpacked in `unpackPhase`. Here is an example: https://github.com/yegortimoshenko/dotfiles/blob/d9b9085ea10cbb4dd6fc6f8505ae458d874cf7bf/pkgs/excelsiorJET/default.nix#L18

Previously, `buildFHSUserEnv` wouldn't run inside Nix sandbox, but that has been fixed: https://github.com/NixOS/nixpkgs/issues/31104
