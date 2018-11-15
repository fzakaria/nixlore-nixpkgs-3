From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add ctest support to setup hook
Date: Thu, 15 Nov 2018 21:30:07 +0000
Message-ID: <50323.c439196985@nixpkgs.nixlore.dev>
In-Reply-To: <50323@nixpkgs.nixlore.dev>
References: <50323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50323#issuecomment-439196985
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it’s a mistake to use Ninja + CMake in Nixpkgs. At least we shouldn’t do it in the per-package basis that happens right now in a few places. It’s definitely okay to use Ninja when the package has a hand-written ninja file (or in Meson’s case where the developers stubbornly /refuse/ to write a Make backend). But in the CMake case we should do the same thing everywhere. I do think it would be a good idea to add a check phase for Ninja when we are forced to use it, though.
