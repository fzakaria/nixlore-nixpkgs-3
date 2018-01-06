From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: Add module parameter extraConfigFiles
Date: Sat, 06 Jan 2018 15:19:40 +0000
Message-ID: <33276.rc160027707@nixpkgs.nixlore.dev>
In-Reply-To: <33276.patch.96ebc4119b8f@nixpkgs.nixlore.dev>
References: <33276@nixpkgs.nixlore.dev> <33276.patch.96ebc4119b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33276#discussion_r160027707
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -627,7 +639,11 @@ in {
>          Group = "matrix-synapse";
>          WorkingDirectory = cfg.dataDir;
>          PermissionsStartOnly = true;
> -        ExecStart = "${cfg.package}/bin/homeserver --config-path ${configFile} --keys-directory ${cfg.dataDir}";
> +        ExecStart = ''
> +          ${cfg.package}/bin/homeserver \
> +            --config-path ${ concatStringsSep " \\\n  --config-path " ([ configFile ] ++ cfg.extraConfigFiles) } \

Hm, can you show me the desired expansion here? Just eyeballing this, it seems off to me. What about
```nix
lib.concatMapStringsSep " " (x: "--config-path ${x}") ([ configFile ] ++ cfg.extraConfigFiles)
```
