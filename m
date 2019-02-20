From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beanstalkd: new service for existing package
Date: Wed, 20 Feb 2019 21:27:14 +0000
Message-ID: <55953.rc258683682@nixpkgs.nixlore.dev>
In-Reply-To: <55953.rc258669867@nixpkgs.nixlore.dev>
References: <55953@nixpkgs.nixlore.dev> <55953.rc258669867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55953#discussion_r258683682
X-GitHub-Login: flokli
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

From what I read, beanstalkd doesn't really use local files, so you could use
[TemporaryFileSystem=](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#TemporaryFileSystem=) to mask out most of the filesystem too.

Apart from that, you could look into [SystemCallFilter=](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#SystemCallFilter=), and some [resource limits](https://www.freedesktop.org/software/systemd/man/systemd.resource-control.html).
