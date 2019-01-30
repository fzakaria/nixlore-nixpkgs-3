From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade.service: error: executing 'git': No such file or directory
Date: Wed, 30 Jan 2019 20:41:28 +0000
Message-ID: <54946.c459100823@nixpkgs.nixlore.dev>
In-Reply-To: <54946@nixpkgs.nixlore.dev>
References: <54946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54946#issuecomment-459100823
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this reason I have the following in all my machine's `configuration.nix`:

`systemd.services.nixos-upgrade.path = [ pkgs.git ];`

Basically, nix has runtime dependencies that it are intentionally omitted (as optional, I think) when installing or using it.  Not sure if there's a list anywhere, xz and tar I think have been needed previously.
