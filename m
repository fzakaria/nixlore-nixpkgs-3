From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: add missing kubelet dependency for container systemd services
Date: Fri, 24 Jan 2020 12:34:47 +0000
Message-ID: <78313.c578113376@nixpkgs.nixlore.dev>
In-Reply-To: <78313@nixpkgs.nixlore.dev>
References: <78313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78313#issuecomment-578113376
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always mess with `systemd.services.docker-foo.preStart`, which is `types.lines` and will just append your stuff. However, for this use case, have a look at #78366.

I'm neutral on the changes proposed here, but they seem unnecessary.
