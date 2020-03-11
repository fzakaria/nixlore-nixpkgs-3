From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: move documentation to it's own directory
Date: Wed, 11 Mar 2020 06:33:37 +0000
Message-ID: <72160.r372502639@nixpkgs.nixlore.dev>
In-Reply-To: <72160@nixpkgs.nixlore.dev>
References: <72160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72160#pullrequestreview-372502639
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks like a bug in CMake setup hook. It should be fixed there instead.

The issue is that `$shareDocName`

https://github.com/NixOS/nixpkgs/blob/6bba9428d999c29832108622ef24efccc7f28632/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L80

is only defined when using multiple outputs:

https://github.com/NixOS/nixpkgs/blob/6bba9428d999c29832108622ef24efccc7f28632/pkgs/build-support/setup-hooks/multiple-outputs.sh#L55-L67

To fix that here, I suggest adding `outputs = [ "out" "doc" ];` between `pname` and `src`.

Edit: Opened an issue about the underlying problem: https://github.com/NixOS/nixpkgs/issues/82304
