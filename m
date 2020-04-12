From: "shuhaowu" <shuhaowu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib with enableQt = false will attempt to use Qt and if Qt is imported by another package
Date: Sun, 12 Apr 2020 13:35:17 +0000
Message-ID: <85046.c612615511@nixpkgs.nixlore.dev>
In-Reply-To: <85046@nixpkgs.nixlore.dev>
References: <85046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85046#issuecomment-612615511
X-GitHub-Login: shuhaowu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect matplotlib is detecting if it can import pyside, which is possible as pyside exist in this nix shell environment. However, if enableqt is explicitly false, the nix build of matplotlob shouldn't try to use it IMO.
