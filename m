From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librecad: fix build
Date: Thu, 09 Jan 2020 17:44:46 +0000
Message-ID: <77348.r340700394@nixpkgs.nixlore.dev>
In-Reply-To: <77348@nixpkgs.nixlore.dev>
References: <77348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77348#pullrequestreview-340700394
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't use the `qt5` namespace for its packages, and restore how it was before.
It's actually specifically in the documentation to do this, because `libsForQt5.callPackage` ensures the correct versions of the packages are in scope. This should also use `mkDerivation` and not `stdenv.mkDerivation`. (it's the qt5 specific one in scope).
