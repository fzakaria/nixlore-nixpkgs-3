From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] discourse: init at 2.4.1
Date: Sat, 28 Mar 2020 00:23:36 +0000
Message-ID: <83438.c605366133@nixpkgs.nixlore.dev>
In-Reply-To: <83438@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438#issuecomment-605366133
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi. Thank you for working on this. I'm pretty familiar with Discourse, so I'll try to help out in whatever way I can. Did you consider the approach of managing their Docker container instead of packaging the internals?

Thanks! I've did consider that but it feels like cheating and I think there's a considerable value to be able to deploy w/o Docker:
- you can tweak parts of the stack easily with Nix and all services use the defaults we're used to
- security (looks like the base is `ubuntu/xenial64`, had to look it up as it is not obvious)
- `discourse-docker` has a bit exotic layout with `launch` shell script you use to manage all instances, most of what it (the repo) does is now part of this PRs module

NixOS approach allows for better granularity as you can split each part into its own container or even build Docker containers. Upstream could benefit from this as well since it doesn't look that problematic apart from application data dir issues (as it is not designed to be installed in one place and run at some other state dir, which is not that hard to fix either I guess).
