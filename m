From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: icu-config package reports wrong location for --incpkgdatafile
Date: Mon, 14 Oct 2019 23:16:21 +0000
Message-ID: <71142.c541970043@nixpkgs.nixlore.dev>
In-Reply-To: <71142@nixpkgs.nixlore.dev>
References: <71142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71142#issuecomment-541970043
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it was introduced in https://github.com/NixOS/nixpkgs/commit/17a3f6a6fa33de932fcd6e31c7a81db88af794b5. Probably to avoid `coreutils` dependency in `icu` package. Though, it still depends on `bash` via `result/share/icu/64.2/install-sh`, that should be probably moved to `dev` output too. And the paths will need to be patched in the https://github.com/unicode-org/icu/blob/1e65be7d1ad3f6adc224cf8bbcf3381236640f12/icu4c/source/config/icu-config-bottom#L332, possibly in similar way to how it is done here:

https://github.com/NixOS/nixpkgs/blob/1016bfcff1df163aff75d908df1e00f897a29b9b/pkgs/development/libraries/icu/base.nix#L67-L68
