From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Sat, 10 Oct 2020 09:26:44 +0000
Message-ID: <84324.rc502769452@nixpkgs.nixlore.dev>
In-Reply-To: <84324.rc502683301@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.rc502683301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r502769452
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
> @@ -0,0 +1,162 @@
> [...]
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.baseDir}' - ${cfg.user} - - -"
> +    ];
> +
> +    users.users = optionalAttrs (cfg.user == "icecc") {
> +      icecc =  {
> +        description = "Icecc daemon user";
> +        home = cfg.baseDir;

I dug into the source code and found out that the `libcap-ng` support removes the requirement to start as root to receive remote compile environments documented in the README. The service now uses `DynamicUser` and `AmbientCapabilities` with `RuntimeDirectory` and `StateDirectory` and works fine with YOCTO dunfell and an OpenSSL test compilation. The basedir and user creation has been removed in the process.
