From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi doesn't display hicolor icons
Date: Mon, 23 Dec 2019 02:30:54 +0000
Message-ID: <76196.c568332713@nixpkgs.nixlore.dev>
In-Reply-To: <76196@nixpkgs.nixlore.dev>
References: <76196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76196#issuecomment-568332713
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace I didn't have it installed before, but it works after adding it, thank you! Should this be added as a propagatedBuildInput in rofi?

It's possible to use `wrapGAppsHook` and put `hicolor-icon-theme` in `buildInputs`.
This will prefix `XDG_DATA_DIRS` with `hicolor-icon-theme`, so it wouldn't need to be installed.
However, I just recommend to have the theme installed if icons are being installed there.
