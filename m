From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Sun, 18 Apr 2021 13:46:43 +0000
Message-ID: <85933.c821994190@nixpkgs.nixlore.dev>
In-Reply-To: <85933@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#issuecomment-821994190
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from all the things this makes better, it also introduces an interesting side-effect.

Every time any part of the system path changes, `config.system.path` changes, which means that the `ExecStart` of the container units changes which causes the containers to be restarted on every configuration switch that also changes the system path in some way.

cc @ajs124 Tracked internally as `#195`
