From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] docker, dockerTools: Unpin Go 1.9 (remove Go from Docker closure)
Date: Mon, 04 Jun 2018 13:04:16 +0000
Message-ID: <41435.c394347123@nixpkgs.nixlore.dev>
In-Reply-To: <41435@nixpkgs.nixlore.dev>
References: <41435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41435#issuecomment-394347123
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't have to introduce `go_1_9` into `docker/default.nix`, you can simply put this in `all-packages.nix`:
```
  inherit (callPackage ../applications/virtualization/docker { go = go_1_9; })
    docker_18_03;
  inherit (callPackage ../applications/virtualization/docker { go = go_1_10; })
    docker_18_05;
```
