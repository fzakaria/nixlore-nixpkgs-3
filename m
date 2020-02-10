From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-containers unit options could use lists
Date: Mon, 10 Feb 2020 12:10:28 +0000
Message-ID: <76620.c584093021@nixpkgs.nixlore.dev>
In-Reply-To: <76620@nixpkgs.nixlore.dev>
References: <76620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76620#issuecomment-584093021
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled across this issue when trying to add something to `ExecStartPre`.

@simon-weber You are right about `preStop` not being useful, but you solution requires a change in the systemd definition (where I do not know whether it might break something). It also makes the `serviceConfig` section less of a direct mapping between the unit file and the option.

In my opinion, the correct solution would be to move the values for [`ExecStartPre`](https://github.com/NixOS/nixpkgs/blob/release-19.09/nixos/modules/virtualisation/docker-containers.nix#L188) and [`ExecStopPost`](https://github.com/NixOS/nixpkgs/blob/release-19.09/nixos/modules/virtualisation/docker-containers.nix#L190) to the mergable options [`preStart`](https://nixos.org/nixos/options.html#systemd.services.%3Cname%3E.prestart) and [`postStop`](https://nixos.org/nixos/options.html#systemd.services.%3Cname%3E.postStop).

Note that this fix should not interact with the two other proposed changes https://github.com/NixOS/nixpkgs/pull/77479 and https://github.com/NixOS/nixpkgs/pull/76479.
