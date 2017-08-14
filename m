From: "casey" <casey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mpd: allow configuring playlist directory
Date: Mon, 14 Aug 2017 23:16:38 +0000
Message-ID: <28252.rc133085289@nixpkgs.nixlore.dev>
In-Reply-To: <28252.rc132943526@nixpkgs.nixlore.dev>
References: <28252@nixpkgs.nixlore.dev> <28252.rc132943526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28252#discussion_r133085289
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -62,6 +60,14 @@ in {
>          '';
>        };
>  
> +      playlistDirectory = mkOption {
> +        type = types.path;

Is `types.path` here different from a nix path literal? A path literal being `/this/is/a/path/literal`, as opposed to `"/this/is/just/a/string"`.
