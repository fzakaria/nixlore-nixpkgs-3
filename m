From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Thu, 22 Sep 2016 21:47:21 +0000
Message-ID: <18842.c249037907@nixpkgs.nixlore.dev>
In-Reply-To: <18842@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#issuecomment-249037907
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then the firewall module is broken too...
About `network-pre.target` [source](https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/):

> It's a passive unit: you cannot start it directly and **it is not pulled in by the the network management service, but by the service that wants to run before it**. [...] Services that want to be run before the network is configured should place Before=network-pre.target and **also set Wants=network-pre.target** to pull it in.
