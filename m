From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Thu, 22 Sep 2016 19:48:00 +0000
Message-ID: <18842.r1217545@nixpkgs.nixlore.dev>
In-Reply-To: <18842@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#pullrequestreview-1217545
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm really unsure about this addition.
I haven't looked into nftables yet but maybe we could provide a better interface and use nftables for `networking.firewall` eventually.

Just a few comments:
the logic for the service should be `wants = [ "network-pre.target" ];` not the other way around.

Adding `ruleset` and `rulesetFile` options that are mutually exclusive (`rulesetFile` overrides `ruleset`) seems wrong to me. Either one should suffice.
