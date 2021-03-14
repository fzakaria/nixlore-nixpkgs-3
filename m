From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/containers: add unprivileged option
Date: Sun, 14 Mar 2021 12:24:33 +0000
Message-ID: <67336.c798898112@nixpkgs.nixlore.dev>
In-Reply-To: <67336@nixpkgs.nixlore.dev>
References: <67336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67336#issuecomment-798898112
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I think the best path would be to implement containers module v2.0 (see https://github.com/NixOS/nixpkgs/issues/69414) where we would use systemd-netowrkd and nspawn files which would reduce amount of scripts and workarounds necessary. 

Adding unprivileged and ephemeral options support there should be a trivial task I think.

In fact, this exactly the way I'm currently using unprivileged, ephemeral containers -- a custom stripped-down nixos containers module similar to the one developed in https://github.com/NixOS/nixpkgs/issues/69414.
