From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] domoticz: init at 2020.2
Date: Sat, 10 Oct 2020 14:10:19 +0000
Message-ID: <86404.rc502794640@nixpkgs.nixlore.dev>
In-Reply-To: <86404.patch.89e5a7f31f3b@nixpkgs.nixlore.dev>
References: <86404@nixpkgs.nixlore.dev> <86404.patch.89e5a7f31f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86404#discussion_r502794640
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/domoticz/default.nix b/pkgs/servers/domoticz/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    longDescription = ''
> +      Domoticz is a home automation system that lets you monitor and configure
> +      various devices like: lights, switches, various sensors/meters like
> +      temperature, rain, wind, UV, electra, gas, water and much more
> +    '';
> +    maintainers = with maintainers; [ edcragg ];
> +    homepage = "https://www.domoticz.com/";
> +    license = licenses.gpl3;

The gpl license variants without the `Plus` or `Only` suffix are deprecated, because they do not specify the license well enough. Use `Plus` if the project has "or later" sections in the actual source code files (not the license). Otherwise, use the `Only` suffix.
 
See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
