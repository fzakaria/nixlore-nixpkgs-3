From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beanstalkd: new service for existing package
Date: Wed, 20 Feb 2019 21:53:19 +0000
Message-ID: <55953.rc258692898@nixpkgs.nixlore.dev>
In-Reply-To: <55953.rc258669867@nixpkgs.nixlore.dev>
References: <55953@nixpkgs.nixlore.dev> <55953.rc258669867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55953#discussion_r258692898
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/beanstalkd.nix b/nixos/modules/services/misc/beanstalkd.nix
> @@ -0,0 +1,51 @@
> [...]
> +      description = "Beanstalk Work Queue";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        DynamicUser = true;
> +        Restart = "always";
> +        ExecStart = "${pkg}/bin/beanstalkd -l ${cfg.listen.address} -p ${toString cfg.listen.port}";
> +      };

That sounds great! Unfortunately I'm not overly familiar with beanstalkd and the inner workings (I have an old application currently running on Debian which uses beanstalkd and I'm trying to move the app to NixOS), or setting up limitations with systemd to this extent. Do you have specific suggestions as to what limitations I should add?
