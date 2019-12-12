From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: install desktop file and pixmaps
Date: Thu, 12 Dec 2019 21:55:45 +0000
Message-ID: <72418.c565204692@nixpkgs.nixlore.dev>
In-Reply-To: <72418@nixpkgs.nixlore.dev>
References: <72418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72418#issuecomment-565204692
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are okay with it, I'd prefer if you move the `desktop` and `pixmap` assignments into a `let` expression surrounding the `mkDerivation` (and drop the `optional`).  Then use splices in the `postInstall` as follows:

    postInstall = optional withGui ''
      install -Dm644 ${desktop} $out/share/applications/bitcoin-qt.desktop
      install -Dm644 ${pixmap} $out/share/pixmaps/bitcoin128.png
    '';

While it is a somewhat a matter of preference, I prefer to have lazy evaluation manage what does and does not need to be downloaded.
