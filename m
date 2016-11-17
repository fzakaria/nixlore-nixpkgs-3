From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Thu, 17 Nov 2016 01:45:07 +0000
Message-ID: <19023.c261130098@nixpkgs.nixlore.dev>
In-Reply-To: <19023@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#issuecomment-261130098
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did more testing on my laptop, and did some more updates, the only thing you need now to run it is:

```
services.kubernetes.roles = ["master" "node"];
virtualisation.docker.extraOptions` = "--iptables=false --ip-masq=false -b cbr0";
networking.bridges.cbr0.interfaces = [];
networking.interfaces.cbr0 = {};
```
