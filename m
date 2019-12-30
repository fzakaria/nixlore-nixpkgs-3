From: "simon-weber" <simon-weber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-containers unit options could use lists
Date: Mon, 30 Dec 2019 21:09:41 +0000
Message-ID: <76620.c569797396@nixpkgs.nixlore.dev>
In-Reply-To: <76620@nixpkgs.nixlore.dev>
References: <76620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76620#issuecomment-569797396
X-GitHub-Login: simon-weber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it's a systemd issue: it already seems to support using lists, but docker-containers doesn't make use of them.

`preStop` doesn't seem to help. It results in `serviceConfig.ExecStop` being set as well, so causes the same error.

To clarify, I'm proposing something like this:
```diff
# virtualisation/docker-containers.nix
- ExecStopPost = "-${pkgs.docker}/bin/docker rm -f %n";
+ ExecStopPost = [ "-${pkgs.docker}/bin/docker rm -f %n" ]; 
```

That would let docker-containers users who want to append other tasks avoid copying in the upstream config and overriding it:
```diff
# myconfig.nix
    docker-containers.foo = {
      ...
    };
    systemd.services.docker-foo = {
      serviceConfig = {
-       ExecStopPost = pkgs.lib.mkForce [ "-${pkgs.docker}/bin/docker rm -f %n" "my-custom-task" ];
+       ExecStopPost = [ "my-custom-task" ];
      };
    };
```
