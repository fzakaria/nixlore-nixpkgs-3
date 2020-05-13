From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: build chromiumOzone
Date: Wed, 13 May 2020 12:45:55 +0000
Message-ID: <85197.c627958705@nixpkgs.nixlore.dev>
In-Reply-To: <85197@nixpkgs.nixlore.dev>
References: <85197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85197#issuecomment-627958705
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker I'm not sure what you mean. I was suggesting `chromium-experimental` as that seems to fit best IMO while e.g. `chromium-unstable` sounds more like e.g. a more recent / development version (but this is up for discussion).

Regarding hardware accelerated video decode with Ozone: That seems to be tricky (and it's probably best to ignore this for now). I got past the `libva` initialisation errors but VA-API still wasn't selected for decoding (I didn't have a closer look, but there seem to be code paths for this). My latest attempt is here: https://github.com/primeos/nixpkgs/commits/chromium-experimental

And lastly some core members should probably decide if it's ok to build a second Chromium derivation on Hydra.
