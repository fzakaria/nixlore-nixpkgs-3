From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.3
Date: Fri, 18 Dec 2026 05:47:07 +0000
Message-ID: <603606.rc4973426904@nixpkgs.nixlore.dev>
In-Reply-To: <603606.patch.c210ba564f1b@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.patch.c210ba564f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4973426904
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218054707.9szrHnBNb8mU9pUTmsvcTih_EOUQklvpVwDB-q-b8wQ@z>

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -1,227 +1,400 @@
> [...]
> -      substituteInPlace \
> -        packages/desktop/src/main/windows/appearance.ts \
> -        packages/desktop/src/main/windows/early.ts \
> -        packages/desktop/src/main/service/desktop-cli.ts \
> -        packages/desktop/src/main/service/sidecar-probe.ts \
> -        --replace-fail "process.resourcesPath" "'$out/opt/opencode-desktop/resources'"
> -    '';
> +  zigHashes = {

Do we have to use the pre-packaged Zig? Can’t we just use the Zig provided by nixpkgs?
