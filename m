From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Thu, 11 Jun 2020 15:04:03 +0000
Message-ID: <88940.rc438853446@nixpkgs.nixlore.dev>
In-Reply-To: <88940.rc438781226@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev> <88940.rc438781226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#discussion_r438853446
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/convos.nix b/nixos/modules/services/web-apps/convos.nix
> @@ -0,0 +1,66 @@
> [...]
> +        ExecStart = "${pkgs.convos}/bin/convos daemon";
> +        Restart = "on-failure";
> +        StateDirectory = "convos";
> +        WorkingDirectory = "%S/convos";
> +        DynamicUser = true;
> +        MemoryDenyWriteExecute = true;
> +        ProtectSystem = "strict";
> +        ProtectHome = true;

Thanks @talyz @aanderse :)  I've removed `ProtectSystem=strict`.

Seems like `ProtectHome=read-only` is implied by `DynamicUser=true` according to the documentation, so keeping `ProtectHome=true`.

Added `SystemCallFilter`, `SystemCallArchitectures`, `CapabilityBoundingSet`, and some more flags highlighted by `systemd-analyze security`.

```
→ Overall exposure level for convos.service: 1.3 OK 🙂
```

Does this look ok?
