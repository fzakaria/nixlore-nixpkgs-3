From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I undefine a systemd option
Date: Sun, 12 Apr 2020 01:27:06 +0000
Message-ID: <84955.c612547899@nixpkgs.nixlore.dev>
In-Reply-To: <84955@nixpkgs.nixlore.dev>
References: <84955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84955#issuecomment-612547899
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try:
> 
> ```
> systemd.services.someservice.serviceConfig.StartLimitInterval = pkgs.lib.mkForce null;
> ```

@doronbehar I already tried that, it has the same effect as foring it to `""`: Will render out as `StartLimitInterval=` in the unit file and result in a red `Failed to parse sec value, ignoring:`.
