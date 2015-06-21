From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig ignoring fonts installed with nix-env
Date: Sun, 21 Jun 2015 08:38:37 +0000
Message-ID: <8318.c113877808@nixpkgs.nixlore.dev>
In-Reply-To: <8318@nixpkgs.nixlore.dev>
References: <8318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8318#issuecomment-113877808
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the intention was to let NixOS have its completely separate fonts configuration, then, keeping in mind the fact that we definitely want working fontconfig on non-NixOS, it might be better to:
- drop this patch all together, letting fontconfig get all its configuration from `$out` by default,
- generate custom config for NixOS (probably somewhere in the store; why is it being add to `/etc` via `config.environment` right now?),
- make fontconfig read it by means of `$FONTCONFIG_FILE` and `$FONTCONFIG_PATH`.
