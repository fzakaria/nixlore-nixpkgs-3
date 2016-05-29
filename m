From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker does not build with systemd 230 (unstable branch)
Date: Sun, 29 May 2016 05:11:21 +0000
Message-ID: <15796.c222343187@nixpkgs.nixlore.dev>
In-Reply-To: <15796@nixpkgs.nixlore.dev>
References: <15796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15796#issuecomment-222343187
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changing `DOCKER_BUILDTAGS = [ "journald" ]` to `DOCKER_BUILDTAGS = [  ]
`in pkgs/applications/virtualization/docker/default.nix fixes the build; i'm not sure if it causes runtime issues.
