From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Wed, 05 Dec 2018 18:51:43 +0000
Message-ID: <51551.rc239191878@nixpkgs.nixlore.dev>
In-Reply-To: <51551.rc238995549@nixpkgs.nixlore.dev>
References: <51551@nixpkgs.nixlore.dev> <51551.rc238995549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51551#discussion_r239191878
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -639,8 +638,18 @@ in
>          ''
>          ${cfg.preStart}
>          ${cfg.package}/bin/nginx -c ${configFile} -p ${cfg.stateDir} -t
> +
> +        # The nginx configuration test might have created log files as root,
> +        # make sure the nginx user/group can write to them.
> +        chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}

Please check thats variant:

```
      preStart =  mkOption {
        type = types.lines;
        default = ''
          test -d "${cfg.stateDir}" || mkdir -m 750 "${cfg.stateDir}"
          test -d "${cfg.stateDir}/logs" || mkdir -m 750 -p "${cfg.stateDir}/logs"
          test `stat -c %a:%U:%G "${cfg.stateDir}"` = "750:${cfg.user}:${cfg.group}" || (chmod 750 "${cfg.stateDir}" && chown ${cfg.user}:${cfg.group} "${cfg.stateDir}")
          test `stat -c %a:%U:%G "${cfg.stateDir}/logs"` = "750:${cfg.user}:${cfg.group}" || (chmod 750 "${cfg.stateDir}/logs" && chown ${cfg.user}:${cfg.group} "${cfg.stateDir}/logs")
          ${pkgs.su-exec}/bin/su-exec ${cfg.user}:${cfg.group} /run/wrappers/bin/nginx -c ${configFile} -p ${cfg.stateDir} -t
        '';
...
    systemd.services.nginx = {
      preStart = 
      ''
        ${cfg.preStart}
      '';
...
    security.wrappers.nginx = {
      source = "${cfg.package}/bin/nginx";
      capabilities = "cap_net_bind_service+eip";
      owner = cfg.user;
      group = cfg.group;
      permissions = "u+rx,g+x";
    };

```
Instead of fixing permissions of files created by "nginx -t", we can run "nginx -t" with dropped privileges, using su-exec. In this case nginx will create log files with correct permissions. So all we need to do is create /var/spool/nginx writeable for nginx (maybe even for nginx group).
