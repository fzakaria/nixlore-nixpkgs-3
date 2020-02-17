From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go get breaks with "ld: framework not found CoreFoundation"
Date: Mon, 17 Feb 2020 20:51:09 +0000
Message-ID: <80177.c587153434@nixpkgs.nixlore.dev>
In-Reply-To: <80177@nixpkgs.nixlore.dev>
References: <80177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80177#issuecomment-587153434
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is during the build rather not the download. In which case this is expected, "installing" built time dependencies doesn't really work with nix. Compilers and interpreters generally need a build environment, see https://nixos.wiki/wiki/FAQ/I_installed_a_library_but_my_compiler_is_not_finding_it._Why%3F for more details.
