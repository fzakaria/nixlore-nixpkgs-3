From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rtv: 1.14.1 -> 1.15.1
Date: Tue, 25 Apr 2017 21:07:44 +0000
Message-ID: <25207.rc113312117@nixpkgs.nixlore.dev>
In-Reply-To: <25207.patch.268e88830c06@nixpkgs.nixlore.dev>
References: <25207@nixpkgs.nixlore.dev> <25207.patch.268e88830c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25207#discussion_r113312117
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtv/default.nix b/pkgs/applications/misc/rtv/default.nix
> @@ -1,16 +1,20 @@
> [...]
>      repo = "rtv";
>      rev = "v${version}";
> -    sha256 = "03106sdsvj4zjjaqqg7qvm3n959plvy08a6n28ir1yf67kwzsx8a";
> +    sha256 = "037dhds1prxj7vsq15dr46wk3pfk3ixr0d60m3h796b6nbc1spya";
>    };
>  
> +  buildInputs = with pythonPackages; [
> +    vcrpy

You need to add it to `propagatedBuildInputs` instead.
