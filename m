From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.elm-test: No such file or directory
Date: Tue, 14 May 2019 16:01:59 +0000
Message-ID: <45280.c492301353@nixpkgs.nixlore.dev>
In-Reply-To: <45280@nixpkgs.nixlore.dev>
References: <45280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45280#issuecomment-492301353
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I do to fix it for now https://github.com/turboMaCk/nix-elm-tools/blob/master/patch-bin-wrap.nix

basically, I mock `binwrap` with noop script and put `elmi-to-json` to the expected location in derivation itself.

you can use my thing https://github.com/turboMaCk/nix-elm-tools just note that at this point elmi-to-json itself is downloaded as a binary (darwin or linux).
