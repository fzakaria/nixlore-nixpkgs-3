From: "nezumi1503" <nezumi1503@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-qt5 fails to build on stable
Date: Sat, 10 Aug 2019 11:02:45 +0000
Message-ID: <65716.c520139982@nixpkgs.nixlore.dev>
In-Reply-To: <65716@nixpkgs.nixlore.dev>
References: <65716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65716#issuecomment-520139982
X-GitHub-Login: nezumi1503
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner So I removed the nixos-unstable lines, installed printer drivers from stable, removed the unstable channel, did garbage collection and did ` nixos-rebuild --upgrade switch` and still it fails building. If I remove the fcitx.engine like this:
    inputMethod = {
                 enabled = "fcitx";
\#                 fcitx.engines = with pkgs.fcitx-engines; [ hangul ];
                  };
Upgrade proceeds without issues but as soon as I uncomment it, it fails.
