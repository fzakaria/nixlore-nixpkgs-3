From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Mon, 26 Mar 2018 15:04:44 +0000
Message-ID: <33903.c376198605@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#issuecomment-376198605
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a not perfectly clean but it should be reviewable.  
What would need special attention are the wrappers/setup-hook. It's a part that I find tricky and stopped touching once it "worked".
I also would like to know if awesome works since I expect it to be one of the most used package (or at least the most annoying breakage).

It's nearly impossible to get a perfect nox review as there is always one package failing (not due to my changes) so after this rebase I just checked  lpeg/neovim-unwrapped/luadbi (I did fix lots of packages during previous nox-review passes) etc.
To update the packages:
`maintainers/scripts/update-luarocks-packages.sh pkgs/top-level/lua-generated-packages.nix`
should be ok. the generation works for now with a small whitelist at maintainers/scripts/lua_packages.sh . I uploaded myself some rocks (which is why it uses a different luarocks manifest than the default) but hopefully once it supports rockspec, these can be removed.
Some of the generated packages require external dependencies. The luarocks - nix mapping is not evident, also luarocks consider that headers and libraries should have the same parent folder (which doesn't work on nix with multioutput packages in nix). These package thus need to be overriden manually as is done at the beginning of lua-packages. 

It should be fairly easy to add rockspec support since most projects include the rockspec in their repo, one should just need to record the path to the rockspec in the derivation but I haven't tested it yet.
