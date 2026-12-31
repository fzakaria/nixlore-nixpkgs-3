From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] openssh: clean up and move to by-name
Date: Thu, 31 Dec 2026 21:10:26 +0000
Message-ID: <608718.rc5112769547@nixpkgs.nixlore.dev>
In-Reply-To: <608718.rc5094234150@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev> <608718.rc5094234150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#discussion_r5112769547
X-GitHub-Login: numinit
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

Yeah... pkgs/by-name/ma/mattermostLatest is one where I did this. You need to pass the overrides down, basically. (I also did the autoupdate differently there because I didn't know about the `pos` attribute for `mkDerivation`...)
