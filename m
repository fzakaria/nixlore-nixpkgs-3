From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Thu, 26 Mar 2020 04:04:15 +0000
Message-ID: <83406.rc398305784@nixpkgs.nixlore.dev>
In-Reply-To: <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev> <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#discussion_r398305784
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,112 @@
> [...]
> +    systemd.services.pixiecore = {
> +      description = "Pixiecore server";
> +      after = [ "network.target"];
> +      wants = [ "network.target"];
> +      wantedBy = [ "multi-user.target"];
> +      serviceConfig = {
> +        Type="simple";
> +        PIDFile="/run/pixiecore.pid";

I don't think you need this. Pixiecore doesn't write out a PID file, so this file will never be populated, and will just confuse systemd and users.
