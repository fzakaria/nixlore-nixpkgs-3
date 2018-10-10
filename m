From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openra: 20180307 -> 20180923
Date: Wed, 10 Oct 2018 16:40:39 +0000
Message-ID: <47545.rc224154838@nixpkgs.nixlore.dev>
In-Reply-To: <47545.patch.dc77bf76189c@nixpkgs.nixlore.dev>
References: <47545@nixpkgs.nixlore.dev> <47545.patch.dc77bf76189c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47545#discussion_r224154838
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
> @@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
>      wrapProgram $out/lib/openra/launch-game.sh \
>        --prefix PATH : "${binaries}" \
>        --prefix LD_LIBRARY_PATH : "${runtime}"
> +      --set TERM "xterm"

```diff
-     --prefix LD_LIBRARY_PATH : "${runtime}"
+     --prefix LD_LIBRARY_PATH : "${runtime}" \
      --set TERM "xterm"
```
