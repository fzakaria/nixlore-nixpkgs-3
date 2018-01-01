From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enh/boost with numpy extension
Date: Mon, 01 Jan 2018 22:26:12 +0000
Message-ID: <32414.c354681463@nixpkgs.nixlore.dev>
In-Reply-To: <32414@nixpkgs.nixlore.dev>
References: <32414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32414#issuecomment-354681463
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has a problem in that turns on numpy even when Python is disabled;

    nix-repl> (pkgs.boost165.override {enablePython=false; } )                                                                                                                                                         
    error: assertion failed at /home/bnikolic/oss/nixpkgs/pkgs/development/libraries/boost/generic.nix:29:1                                                                                                            

And Python is disabled by default when cross building meaning this can cause quite a lot of errors.
