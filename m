From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentimestamps: 0.2.1 -> 0.3.0, opentimestamps-client: 0.5.1 -> 0.6.0
Date: Fri, 27 Apr 2018 18:32:14 +0000
Message-ID: <39599.c385056610@nixpkgs.nixlore.dev>
In-Reply-To: <39599@nixpkgs.nixlore.dev>
References: <39599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39599#issuecomment-385056610
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'v split the commits.

As mentioned in my [introductory PR](https://github.com/NixOS/nixpkgs/pull/36414), we can't use pypi for this package. I've added some source comments to clarify this.

By the way, here's a usage example to help reviewing:
```
echo 'data to timestamp' | $(nix-build --no-out-link <dev-nixpkgs> -A opentimestamps-client)/bin/ots stamp
```
