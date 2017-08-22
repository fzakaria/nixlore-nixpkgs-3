From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airsonic: init at 10.0.0
Date: Tue, 22 Aug 2017 19:42:46 +0000
Message-ID: <28476.rc134582313@nixpkgs.nixlore.dev>
In-Reply-To: <28476.rc134567870@nixpkgs.nixlore.dev>
References: <28476@nixpkgs.nixlore.dev> <28476.rc134567870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28476#discussion_r134582313
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -0,0 +1,119 @@
> [...]
> +          The memory limit (max Java heap size) in megabytes.
> +          Default: 100
> +        '';
> +      };
> +
> +      transcoders = mkOption {
> +        type = types.listOf types.path;
> +        default = [ "${pkgs.ffmpeg.bin}/bin/ffmpeg" ];

Oops, I guess you're right! (But didn't test.) Grepping for "defaultText" in nixpkgs gives some examples of escaping. I guess try one type of escape (backslash or double single quotes) and check the result?
