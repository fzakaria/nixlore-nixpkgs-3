From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.2 -> 1.6.3
Date: Mon, 12 Mar 2018 16:44:34 +0000
Message-ID: <36865.rc173865867@nixpkgs.nixlore.dev>
In-Reply-To: <36865.patch.7c0c888d820a@nixpkgs.nixlore.dev>
References: <36865@nixpkgs.nixlore.dev> <36865.patch.7c0c888d820a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36865#discussion_r173865867
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -1,36 +1,37 @@
> [...]
> +  meta = with lib; {
>      description = "An open source MQTT v3.1/3.1.1 broker";
> -    platforms = stdenv.lib.platforms.unix;
> +    homepage = https://mosquitto.org/;
>      # http://www.eclipse.org/legal/epl-v10.html (free software, copyleft)
> -    license = stdenv.lib.licenses.epl10;
> +    license = licenses.epl10;
> +    maintainer = with maintainers; [ peterhoeg ];

`maintainers =` instead.
