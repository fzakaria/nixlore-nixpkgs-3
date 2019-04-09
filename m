From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: add `ec2_sd_configs` section to `scrape_configs`
Date: Tue, 09 Apr 2019 12:36:02 +0000
Message-ID: <54691.r224373138@nixpkgs.nixlore.dev>
In-Reply-To: <54691@nixpkgs.nixlore.dev>
References: <54691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54691#pullrequestreview-224373138
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@thefloweringash note I just merged PR https://github.com/NixOS/nixpkgs/pull/58255 which adds the `prometheus2` service. 

I see that the `ec2_sd_config` options are different between [1.8](https://prometheus.io/docs/prometheus/1.8/configuration/configuration/#ec2_sd_config) and [2.8](https://prometheus.io/docs/prometheus/2.8/configuration/configuration/#ec2_sd_config). So I think it makes sense starting to split the options for these version. Like having both `promTypes.ec2_sd_config_v1` and `promTypes.ec2_sd_config_v2`. 

I also agree it would be nice to have a  `extraConfigs` in `scrapeConfigs` like you suggest.
