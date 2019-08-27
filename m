From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] valgrind: fix shebang in outputs
Date: Tue, 27 Aug 2019 07:20:02 +0000
Message-ID: <67548.rc317927616@nixpkgs.nixlore.dev>
In-Reply-To: <67548.patch.3db523e09e98@nixpkgs.nixlore.dev>
References: <67548@nixpkgs.nixlore.dev> <67548.patch.3db523e09e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67548#discussion_r317927616
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
> @@ -64,6 +64,8 @@ stdenv.mkDerivation rec {
>          --replace 'obj:/usr/X11R6/lib' 'obj:*/lib' \
>          --replace 'obj:/usr/lib' 'obj:*/lib'
>      done
> +
> +    patchShebangs $out/bin/{callgrind_control,callgrind_annotate}

If `perl` is in `buildInputs` these should get patched properly automatically.
```suggestion
```
