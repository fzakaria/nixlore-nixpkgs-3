From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix is not in binary cache for aarch64
Date: Sun, 03 Nov 2019 15:29:08 +0000
Message-ID: <72717.c549148112@nixpkgs.nixlore.dev>
In-Reply-To: <72717@nixpkgs.nixlore.dev>
References: <72717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72717#issuecomment-549148112
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that `nlohmann_json` timeouts in test `test-unicode_all` which checks 8860608 test cases and this does not fit into the 1500 second limit ([log](https://hydra.nixos.org/build/105048971/nixlog/1)).

Suggestion: increase the time limit for this particular test or decrease the number of cases for this test.

Oddly enough this package has no maintainer, which is not ideal as this is a critical package because it's a direct dependency of `nix`.

CCing @dtzWill as he did most of the package changes recently.
