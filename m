From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Allow to override serviceConfig
Date: Mon, 16 Sep 2019 15:04:22 +0000
Message-ID: <41446.c531818620@nixpkgs.nixlore.dev>
In-Reply-To: <41446@nixpkgs.nixlore.dev>
References: <41446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41446#issuecomment-531818620
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aszlig, this surprises me as I'm still running in exactly the same issue as described in the SO question here: https://stackoverflow.com/questions/50678639/how-to-change-the-serviceconfig-of-a-service-defined-in-nixpkgs-from-configurati

If I try to set the `ExecStart` part of the `serviceConfig` for eg. `systemd.services.kibana` I always get the following `error: attribute 'systemd.services.kibana.serviceConfig.ExecStart' already defined` without me explicitly defining it.  If I adjust this to merge the existing kibana config, I get the `infinite recursion` error

I'm using the 19.03 channel..

I'm already setting a lot of `systemd.services` configurations myself, but not for kibana.  I'll keep trying to find out if I can get it to work as expected.  `mkForce` or `mkOverride` don't help either..
