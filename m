From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunner-pass: init at version v1.3.0
Date: Mon, 26 Mar 2018 05:17:11 +0000
Message-ID: <37494.c376048891@nixpkgs.nixlore.dev>
In-Reply-To: <37494@nixpkgs.nixlore.dev>
References: <37494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37494#issuecomment-376048891
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that `krunner-pass` is calling `pass` as a subprocess https://github.com/akermu/krunner-pass/blob/a541cf126689fa27665248aa1d7f934fc551a0c7/pass.cpp#L196.
`krunner-pass` needs to be patched to point to the nix store path.

A simple example of how it should be done can be found [here](https://github.com/NixOS/nixpkgs/tree/a148686a6275a72317ebbb53bd1532c706257190/pkgs/desktops/plasma-5/plasma-vault).
