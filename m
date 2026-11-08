From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Sun, 08 Nov 2026 19:47:52 +0000
Message-ID: <543034.rc4507558252@nixpkgs.nixlore.dev>
In-Reply-To: <543034.patch.6f4d14e8ded5@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.patch.6f4d14e8ded5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4507558252
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108194752.yubLfgi8OhCMk6lJFd4UrqHmfpSUPGgOq2AJyZtSkXg@z>

> diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      unitConfig.ConditionPathExists = "/var/lib/isponsorblocktv/config.json";
> +
> +      serviceConfig = {

I haven't had a chance to have a look but I noticed that stopping the service takes a long time:
```
Nov 08 19:00:49 systemd[1]: Stopping iSponsorBlockTV - SponsorBlock client for YouTube TV...
Nov 08 19:02:19 systemd[1]: isponsorblocktv.service: State 'stop-sigterm' timed out. Killing.
Nov 08 19:02:19 systemd[1]: isponsorblocktv.service: Killing process 218264 (.iSponsorBlockT) with signal SIGKILL.
Nov 08 19:02:19 systemd[1]: isponsorblocktv.service: Main process exited, code=killed, status=9/KILL
Nov 08 19:02:19 systemd[1]: isponsorblocktv.service: Failed with result 'timeout'.
Nov 08 19:02:19 systemd[1]: Stopped iSponsorBlockTV - SponsorBlock client for YouTube TV.
```

I'm not sure if there is something we can tweak here or if it is for upstream to fix, still worth flagging.
