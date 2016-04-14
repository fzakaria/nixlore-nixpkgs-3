From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kdevelop5 beta 2
Date: Thu, 14 Apr 2016 12:27:46 +0000
Message-ID: <14638.c209913943@nixpkgs.nixlore.dev>
In-Reply-To: <14638@nixpkgs.nixlore.dev>
References: <14638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14638#issuecomment-209913943
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm This looks like a failure in `fixQtModuleCMakeConfig`; see [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/5.5/qtscript/default.nix#L8). The CMake file should be getting the shared library from the `$out` output, rather than the `$dev` output.
