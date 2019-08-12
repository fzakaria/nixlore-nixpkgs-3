From: "Drakonis" <Drakonis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Mon, 12 Aug 2019 01:18:01 +0000
Message-ID: <64922.c520277943@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-520277943
X-GitHub-Login: Drakonis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the absence of `stateVersion`, setting it to `19.03` should be enough to deal with this, however, an in-place NixOS install from another distribution will cause the generated configuration file to use whatever `stateVersion` currently set on nixpkgs, causing this error until it is adjusted to use the latest release `stateVersion`.
