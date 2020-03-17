From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: fix inverted assertion for reverse path filtering
Date: Tue, 17 Mar 2020 01:26:54 +0000
Message-ID: <73533.c599831210@nixpkgs.nixlore.dev>
In-Reply-To: <73533@nixpkgs.nixlore.dev>
References: <73533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73533#issuecomment-599831210
X-GitHub-Login: notgne2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this change has made it fail if `checkReversePath` is set to a string, which as far as I know should be allowed, seeing https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/firewall.nix#L120 and https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/firewall.nix#L418
