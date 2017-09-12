From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.pullImage` fails to pull image when behind corporate proxy
Date: Tue, 12 Sep 2017 13:35:54 +0000
Message-ID: <29271.c328855258@nixpkgs.nixlore.dev>
In-Reply-To: <29271@nixpkgs.nixlore.dev>
References: <29271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29271#issuecomment-328855258
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kuznero can you try with `nix-build -E 'with import <nixpkgs> {}; pkgs.runCommand "pull" {} "${pkgs.skopeo}/bin/skopeo copy docker://library/ubuntu docker-archive://$out:ubuntu:latest"'` to see if it works well with proxy?
