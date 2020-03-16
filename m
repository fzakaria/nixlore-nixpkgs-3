From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: allow setting a readable name for peers
Date: Mon, 16 Mar 2020 00:49:27 +0000
Message-ID: <71737.c599291336@nixpkgs.nixlore.dev>
In-Reply-To: <71737@nixpkgs.nixlore.dev>
References: <71737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71737#issuecomment-599291336
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An bonus use of the friendly name introduced by this PR would be the Prometheus exporter for Wireguard, which has [a feature to export friendly names](https://github.com/MindFlavor/prometheus_wireguard_exporter/tree/2.0.0#systemd-service-file) if given a config file with names as `# comments`. With this PR merged, such a config could be generated from NixOS WG config instead, and we could get rid of [this option](https://nixos.org/nixos/options.html#services.prometheus.exporters.wireguard.wireguardconfig).
