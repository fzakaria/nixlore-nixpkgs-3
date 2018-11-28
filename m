From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-shell: 8.3.3->8.4.1, fix hardcoded paths
Date: Wed, 28 Nov 2018 18:21:21 +0000
Message-ID: <49385.c442551776@nixpkgs.nixlore.dev>
In-Reply-To: <49385@nixpkgs.nixlore.dev>
References: <49385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49385#issuecomment-442551776
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@krav I stripped the `authorized_keys` file regeneration on each gitlab startup, and added a note about that to the changelog. I'm thinking about simply not backporting 658c865 to 18.09, so for 19.03 everybody will most likely already have a `authorized_keys` file that's using `/var/run/current-system/sw/bin/gitlab-shell` command :-)
