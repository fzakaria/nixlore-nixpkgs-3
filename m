From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: support v2
Date: Mon, 25 Feb 2019 18:50:46 +0000
Message-ID: <56037.r207500053@nixpkgs.nixlore.dev>
In-Reply-To: <56037@nixpkgs.nixlore.dev>
References: <56037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56037#pullrequestreview-207500053
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had a short look at the code. As I'm not a prometheus maintainer, I'm not sure how we shall proceed.

First of all I'm not sure if and when we should deprecate Prometheus 1.x support. The [docs](https://prometheus.io/docs/prometheus/latest/migration/#storage) recommend to host a legacy Prometheus instance for legacy data. However the last release [was in 2017](https://github.com/prometheus/prometheus/releases/tag/v1.8.2) and I'm not sure how long we want to keep this in `nixpkgs` and when to start the deprecation phase.

An idea would be to split this into two modules, deprecate v1 support for 19.03 and replace the v1 module with a minimalistic setup which only serves data, but doesn't scrape anymore on unstable after the release.

But as I said, I'm not a prometheus maintainer and I don't have a strong opinion about this, the above is just an idea :)
