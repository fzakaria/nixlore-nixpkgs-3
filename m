From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: provide option to disable firewall altering
Date: Thu, 18 Jan 2018 14:41:03 +0000
Message-ID: <34008.c358666256@nixpkgs.nixlore.dev>
In-Reply-To: <34008@nixpkgs.nixlore.dev>
References: <34008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34008#issuecomment-358666256
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There also are lots more modules that have this kind of behavior. Do you think it would be a good idea in general, to provide an option allowing altering the firewall?
If so, would it be best to do possibly breaking changes and require the user to explicitly allow creation of firewall rules from now on, or just have the option to change the current behavior?

This is probably related to #19504.

My proposed change is basically the same as in this file: [`nixos/modules/services/monitoring/prometheus/varnish-exporter.nix`](https://github.com/NixOS/nixpkgs/blob/bdb2985949714edb43e63f6ec9df5a9218369917/nixos/modules/services/monitoring/prometheus/varnish-exporter.nix#L40)
