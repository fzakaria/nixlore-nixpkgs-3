From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Mon, 29 Jul 2019 21:15:16 +0000
Message-ID: <65399.c516165280@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-516165280
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logic in `wrapQtAppsHook()` seems iffy: the `elif [ -h "$file" ]` branch will never run for symlinks to files, because `if [ -f "$file" ]` returns success for these. A simple fix is to swap these branches so the `-h` test runs first.
