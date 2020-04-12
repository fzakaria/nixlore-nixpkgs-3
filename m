From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-command-configure: init at 4.2.0 with module
Date: Sun, 12 Apr 2020 15:26:52 +0000
Message-ID: <84926.rc407213733@nixpkgs.nixlore.dev>
In-Reply-To: <84926.rc407204449@nixpkgs.nixlore.dev>
References: <84926@nixpkgs.nixlore.dev> <84926.rc407204449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84926#discussion_r407213733
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/dell-command-configure.nix b/nixos/modules/hardware/dell-command-configure.nix
> @@ -0,0 +1,66 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf config.hardware.dellCommandConfigure.enable {
> +    environment.systemPackages = [ pkgs.dell-command-configure ];
> +
> +    system.activationScripts.dellCommandConfigure =
> +      ''

Managing directories with a oneshot systemd unit felt weird, but so did the solution I went for. I guess I would end up here with something like?
```
ExecStartPre = "mkdir -p /opt/dell/srvadmin/etc";
ExecStart = "ln -fs ${configFile} /opt/dell/srvadmin/etc/omreg.cfg";
LogsDirectory = "openmanage";
StateDirectory = "openmanage";
```
And remove the configuration options? Though I am unclear on how the symlink and directory would be cleaned up in this case.
