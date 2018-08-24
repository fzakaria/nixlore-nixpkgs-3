From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Fri, 24 Aug 2018 13:17:28 +0000
Message-ID: <44842.rc212624861@nixpkgs.nixlore.dev>
In-Reply-To: <44842.rc209245579@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.rc209245579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r212624861
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -0,0 +1,103 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [ zConfFile ];
> +
> +      preStart = ''
> +        # Ensure folder exists or create it and permissions are correct
> +        mkdir -p ${escapeShellArg cfg.dataDir} ${escapeShellArg cfg.logDir}
> +        chmod 750 ${escapeShellArg cfg.dataDir} ${escapeShellArg cfg.logDir}
> +        chown -R zeronet:zeronet ${escapeShellArg cfg.dataDir} ${escapeShellArg cfg.logDir}

It can now be removed in `meguca` as well. Back then when the static numbers where allocated it did not chown everything as this was added later: 36ab89900b51ed4e1d1407caa225e28c1df9da97
As `meguca` might have a large number of image files this could potentially slow down the startup, which why having a static uid/gid would be fine to avoid having to adapt ownership on service start.
