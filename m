From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireshark: 2.6.6 -> 3.0.1 [RDY]
Date: Tue, 09 Apr 2019 16:31:31 +0000
Message-ID: <56776.rc273578686@nixpkgs.nixlore.dev>
In-Reply-To: <56776.rc273244133@nixpkgs.nixlore.dev>
References: <56776@nixpkgs.nixlore.dev> <56776.rc273244133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56776#discussion_r273578686
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
> @@ -98,7 +87,12 @@ in stdenv.mkDerivation {
>      cp ../epan/dfilter/*.h $dev/include/epan/dfilter/
>      cp ../wsutil/*.h $dev/include/wsutil/
>      cp ../wiretap/*.h $dev/include/wiretap
> -  '';
> +
> +  '' + ''
> +      # to remove "cycle detected in the references"

the precedence of if vs + is as little unexpected.
