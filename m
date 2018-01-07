From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: Add module parameter extraConfigFiles
Date: Sun, 07 Jan 2018 14:17:25 +0000
Message-ID: <33276.rc160050684@nixpkgs.nixlore.dev>
In-Reply-To: <33276.rc160027707@nixpkgs.nixlore.dev>
References: <33276@nixpkgs.nixlore.dev> <33276.rc160027707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33276#discussion_r160050684
X-GitHub-Login: johbo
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

Yep sure, here is a snipped from a machine which I did produce this way:

```
ExecStart=/nix/store/f4g8ym6pk6w3g8fb1wk3b4g75p1vfhhl-python2.7-matrix-synapse-0.25.1/bin/homeserver \
  --config-path /nix/store/nmnb1zmni95csqfljwidiyz5mwgn3r1c-homeserver.yaml \
  --config-path /run/keys/matrix-synapse-secret-config \
  --keys-directory /var/lib/matrix-synapse
```

Still, using the other function is a better approach, it would be more obvious for the reader, I'll update it based on `concatMapStringsSep`, hope I'll find some time for it today.
