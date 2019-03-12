From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: fix #49089 by adding libraries files
Date: Tue, 12 Mar 2019 08:23:05 +0000
Message-ID: <57452.c471901363@nixpkgs.nixlore.dev>
In-Reply-To: <57452@nixpkgs.nixlore.dev>
References: <57452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57452#issuecomment-471901363
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other possible implementations include:
- Give up about reusing main package. After all, users are expected to install only one of those, otherwise `nix-store --optimise` can do its jobs. This only matters for build time and distribution.
- Use multi-output package, and patch the main CMakeLists.txt to add some "modules" between each install to each output
- Manage to patch KiCad such that it can search files in another directory (without preventing the user to override these paths)

Also note that license for libraries is CC-BY-SA-4.0 and must be stated. The i18n does not seem to have any license.

I also suggest using the package with libraries by default, as it should be what most user expect.
