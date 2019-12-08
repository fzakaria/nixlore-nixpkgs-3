From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Sun, 08 Dec 2019 19:02:33 +0000
Message-ID: <75103.rc355207155@nixpkgs.nixlore.dev>
In-Reply-To: <75103.rc355048879@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.rc355048879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r355207155
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -0,0 +1,90 @@
> [...]
> +      requires = [ "spacecookie.socket" ];
> +
> +      preStart = ''
> +        mkdir -p ${cfg.root}
> +        chown ${cfg.user}:${cfg.user} ${cfg.root}
> +      '';
> +
> +      serviceConfig = {

Okay sooo. Instead of using a static user, you can also use a [DynamicUser](http://0pointer.net/blog/dynamic-users-with-systemd.html) which would allocate a user if the unit is started.
This also means a lot of other sandboxing options are enabled (like `ProtectSystem` which mounts most of your system read-only) (see also [here](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#DynamicUser=)). Using a dynamic user would mean you don't have to define a user below.

To keep it short, `DynamicUser = true;` implies:
```
ProtectSystem = "strict";
ProtectHome = "read-only";
PrivateTmp = true;
```

In order to get a lot more sandboxing, I also recommend (although I didn't test it for spacecookie):
```
ProtectHome = true; # Stricter than "read-only" which is implied by `DynamicUser`
PrivateDevices = true;
ProtectKernelTunables = true;
ProtectKernelModules = true;
ProtectControlGroups = true;

DynamicUser = true;

CapabilityBoundingSet = "";
NoNewPrivileges = true;

LockPersonality = true;
RestrictRealtime = true;
PrivateMounts = true;
PrivateUsers = true;
# If you are brave: SystemCallFilter = "";
SystemCallArchitectures = "native";
RestrictAddressFamilies = "AF_INET AF_INET6";
```

But I totally understand if that is too much, using DynamicUser or at least ProtectSystem=strict is probably enough.
