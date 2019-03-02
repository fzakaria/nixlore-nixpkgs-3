From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: support v2
Date: Sat, 02 Mar 2019 17:08:46 +0000
Message-ID: <56037.c468939350@nixpkgs.nixlore.dev>
In-Reply-To: <56037@nixpkgs.nixlore.dev>
References: <56037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56037#issuecomment-468939350
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eonpatapon I think we should allow to run both in parallel as one of the main points of keeping both around is to allow users to implement what is recommended in the [prometehus migration guide](https://prometheus.io/docs/prometheus/latest/migration/#storage).

> To retain access to your historic monitoring data we recommend you run a non-scraping Prometheus instance running at least version 1.8.1 in parallel with your Prometheus 2.0 instance [...]

If this is not possible we don't need to spend the effort and can directly replace 1 with 2.
