From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build` fails as user because of fail in tempdir()
Date: Wed, 20 Dec 2017 00:21:16 +0000
Message-ID: <29234.c352927199@nixpkgs.nixlore.dev>
In-Reply-To: <29234@nixpkgs.nixlore.dev>
References: <29234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29234#issuecomment-352927199
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently another way to solve this is setting

    alias mosh-server='systemd-run --user --scope mosh-server'

in the server shell. The session is still gone (looking with `loginctl`) but Nix is working as usual.
