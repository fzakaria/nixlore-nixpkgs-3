From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-media-player: fix startup using wrapQtAppsHook
Date: Thu, 25 Jul 2019 18:56:28 +0000
Message-ID: <65353.c515171233@nixpkgs.nixlore.dev>
In-Reply-To: <65353@nixpkgs.nixlore.dev>
References: <65353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65353#issuecomment-515171233
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, it's preferred to use ```qt5.mkDerivation``` instead of ```stdenv.mkDerivation``` to fix this. By doing that the explicit ```wrapQtAppsHook``` should not be needed. (I just learned it from here: https://github.com/NixOS/nixpkgs/pull/65366#discussion_r307402401)
