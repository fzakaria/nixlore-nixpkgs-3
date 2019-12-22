From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx -t -c: default configuration configured to write to read-only fs
Date: Sun, 22 Dec 2019 04:14:26 +0000
Message-ID: <34378.c568231288@nixpkgs.nixlore.dev>
In-Reply-To: <34378@nixpkgs.nixlore.dev>
References: <34378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34378#issuecomment-568231288
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just hit this trying to deploy Hydra using [simple-hydra](https://github.com/ElvishJerricco/simple-hydra).

On nixpkgs from Dec 3, nginx worked, but on latest master it does not. Reverting https://github.com/NixOS/nixpkgs/commit/2a413da57efc4c2009c984c63def8e9060771269 fixes. @Izorkin could you take a look? Thank you!

```
   services.nginx = {
      enable = true;
      recommendedProxySettings = true;
      virtualHosts."${hostName}" = {
        forceSSL = true;
        enableACME = true;
        locations."/".proxyPass = "http://0.0.0.0:${toString config.services.hydra.port}";
      };
    };
```

```
> journalctl -xe -u nginx
-- A start job for unit nginx.service has begun execution.
-- 
-- The job identifier is 150585.
Dec 22 03:54:01 hydra-server jdf8k5jc38ny3zfshcnxxiw52l9h8x4b-unit-script-nginx-pre-start[18157]: nginx: [alert] could not open error log file: open() "/var/spool/nginx/logs/error.log" failed >
Dec 22 03:54:01 hydra-server jdf8k5jc38ny3zfshcnxxiw52l9h8x4b-unit-script-nginx-pre-start[18157]: 2019/12/22 03:54:01 [warn] 18158#18158: could not build optimal types_hash, you should increas>
Dec 22 03:54:01 hydra-server jdf8k5jc38ny3zfshcnxxiw52l9h8x4b-unit-script-nginx-pre-start[18157]: nginx: the configuration file /nix/store/1xq12ig3ppbn4kc8fvyy3ny6dxa2izw7-nginx.conf syntax is>
Dec 22 03:54:01 hydra-server jdf8k5jc38ny3zfshcnxxiw52l9h8x4b-unit-script-nginx-pre-start[18157]: 2019/12/22 03:54:01 [emerg] 18158#18158: open() "/var/spool/nginx/logs/access.log" failed (13:>
Dec 22 03:54:01 hydra-server jdf8k5jc38ny3zfshcnxxiw52l9h8x4b-unit-script-nginx-pre-start[18157]: nginx: configuration file /nix/store/1xq12ig3ppbn4kc8fvyy3ny6dxa2izw7-nginx.conf test failed
Dec 22 03:54:01 hydra-server systemd[1]: nginx.service: Control process exited, code=exited, status=1/FAILURE
-- Subject: Unit process exited
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- An ExecStartPre= process belonging to unit nginx.service has exited.
-- 
-- The process' exit code is 'exited' and its exit status is 1.
```
