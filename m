From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Thu, 26 Mar 2020 04:05:45 +0000
Message-ID: <83406.rc398306134@nixpkgs.nixlore.dev>
In-Reply-To: <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev> <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#discussion_r398306134
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,112 @@
> [...]
> +      description = "Pixiecore server";
> +      after = [ "network.target"];
> +      wants = [ "network.target"];
> +      wantedBy = [ "multi-user.target"];
> +      serviceConfig = {
> +        Type="simple";
> +        PIDFile="/run/pixiecore.pid";
> +        DynamicUser="yes";

DynamicUser might make it tricky for Pixiecore to read kernel/initrd/etc. files from whatever location the user pointed at above. They'd have to make the files world-readable, since there's no predictable identity to grant access to. Maybe preferable to create a stable system user?
