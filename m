From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Mon, 06 Aug 2018 00:14:01 +0000
Message-ID: <44515.c410558754@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410558754
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4. If `liba` is needed to use `libb`, you can add `liba` to `propagatedBuildInputs` of  `libb`.
5. The setup hooks tent to be undocumented since their source code is short and quite readable. See the [meson](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/meson/setup-hook.sh) and [ninja](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/ninja/setup-hook.sh) ones.
