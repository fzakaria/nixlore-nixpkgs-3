From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble-1.3.0-git-2015-11-08 doesn't show icons
Date: Mon, 21 Mar 2016 16:34:35 +0000
Message-ID: <14084.c199369010@nixpkgs.nixlore.dev>
In-Reply-To: <14084@nixpkgs.nixlore.dev>
References: <14084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14084#issuecomment-199369010
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I presume this pertains to the Qt 5 version of mumble. The package provides SVG icons, so it needs qtsvg at runtime; that is why installing breeze-icons may fix this issue. There are three things the maintainers (@viric @jgeerds @wkennington) need to do to fix this issue:
1. Call the package with `qt5.callPackage`.
2. Include `qtsvg` in `buildInputs`.
3. Wrap the resulting executable(s) with `wrapQtProgram` after `installPhase`.
