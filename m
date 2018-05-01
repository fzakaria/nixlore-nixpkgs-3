From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 01 May 2018 19:04:23 +0000
Message-ID: <20649.c385759054@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-385759054
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mnacamura if you are interested in getting GR.jl working, with the latest update now it depends on an executable (gksqt). To get it working I had to patch it with `patchelf` and have qt in the ld library path (`${pkgs.qt4.out}/lib`). I tried building it (https://github.com/jheinen/gr) but I'm having problems
