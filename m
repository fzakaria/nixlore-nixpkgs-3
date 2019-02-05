From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a programs.podman module
Date: Tue, 05 Feb 2019 10:17:04 +0000
Message-ID: <54925.c460583484@nixpkgs.nixlore.dev>
In-Reply-To: <54925@nixpkgs.nixlore.dev>
References: <54925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54925#issuecomment-460583484
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo right it won't work for a non root user, this is the "main" problem I've got so far. When running as a user `podman` doesn't seem to read `/etc/containers/*` files (this is why I have a [module](https://github.com/vdemeester/home/tree/master/modules/programs) for my user too).

I'll look into tests :wink:
