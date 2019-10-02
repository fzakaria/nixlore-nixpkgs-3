From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.1.6 -> 12.3.5, bundler: 1.17.2 -> 1.17.3
Date: Wed, 02 Oct 2019 19:36:17 +0000
Message-ID: <70216.c537646392@nixpkgs.nixlore.dev>
In-Reply-To: <70216@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216#issuecomment-537646392
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, I accidentally commented on the old PR.

In short, currently the NixOS systemd unit does not clear `/run/gitlab/config/initializers` which can cause issues with this upgrade.

Also, there are some very strange [migration issues](https://gitlab.com/gitlab-org/gitlab/issues/33262) which I had to work around.
