From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperv-daemons: fix binary location to stop error log spam
Date: Tue, 24 Sep 2019 02:52:29 +0000
Message-ID: <69299.rc327407503@nixpkgs.nixlore.dev>
In-Reply-To: <69299.patch.a5872e8bde58@nixpkgs.nixlore.dev>
References: <69299@nixpkgs.nixlore.dev> <69299.patch.a5872e8bde58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69299#discussion_r327407503
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hyperv-daemons/default.nix b/pkgs/os-specific/linux/hyperv-daemons/default.nix
> @@ -31,8 +41,7 @@ let
>      '';
>  
>      postFixup = ''
> -      # kvp needs to be able to find the script(s)
> -      wrapProgram $out/bin/hv_kvp_daemon --prefix PATH : $out/bin
> +      wrapProgram $out/bin/hv_kvp_daemon --prefix PATH : ${lib.makeBinPath [ gawk iproute ]}

should this list not also include `$out/bin`?
