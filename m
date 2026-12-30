From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] openssh: clean up and move to by-name
Date: Wed, 30 Dec 2026 04:18:12 +0000
Message-ID: <608718.rc5094234150@nixpkgs.nixlore.dev>
In-Reply-To: <608718.patch.ef3c0d97ef8d@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev> <608718.patch.ef3c0d97ef8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#discussion_r5094234150
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2273,16 +2271,7 @@ with pkgs;
> [...]
> -    withKerberos = true;
> -  };
> -
> -  openssh_gssapi = opensshPackages.openssh_gssapi.override {
> -    etcDir = "/etc/ssh";
> +  openssh_gssapi = callPackage ../by-name/op/openssh/gssapi.nix {
>      withKerberos = true;
>    };

It's possible to move these into by-name too but it's a bit awkward (you have to do some tricks to get override and overrideAttrs still working correctly)
