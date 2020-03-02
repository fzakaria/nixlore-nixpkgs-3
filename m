From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/service-runner.nix: Allow quotes in commands + test
Date: Mon, 02 Mar 2020 23:05:12 +0000
Message-ID: <81292.c593669354@nixpkgs.nixlore.dev>
In-Reply-To: <81292@nixpkgs.nixlore.dev>
References: <81292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81292#issuecomment-593669354
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very confident extending that perl-based systemd alternative should really be the way to go forward here, and assume many NixOS modules already rely quite heavily on systemd-provided features such as tmpfiles, config/state/runtime directory provisioning, dynamic user/groups and different service type behaviours - probably it'd make more sense for people to handle startup themselves?

I think @nlewo has experimented with something non-systemd as well, maybe he can provide some insights?
