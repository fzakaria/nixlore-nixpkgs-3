From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us fails to build correctly
Date: Mon, 29 Jul 2019 19:43:00 +0000
Message-ID: <65562.c516134489@nixpkgs.nixlore.dev>
In-Reply-To: <65562@nixpkgs.nixlore.dev>
References: <65562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65562#issuecomment-516134489
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just using `qt5.mkDerivation` doesn't change anything, but removing `qtEnv` from `buildInputs` allows it to build. I had to replace `${qtEnv}/bin/qt.conf` with `${qtbase.dev}/bin/qt.conf` as well. Unfortunately, the application doesn't create a window, but the terminal output is normal. Still investigating.
