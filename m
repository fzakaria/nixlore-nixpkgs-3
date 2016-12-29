From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS VMs: `boot.tmpOnTmpfs` tmpfs masks 9P mount-points
Date: Thu, 29 Dec 2016 15:28:07 +0000
Message-ID: <21490.c269645837@nixpkgs.nixlore.dev>
In-Reply-To: <21490@nixpkgs.nixlore.dev>
References: <21490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21490#issuecomment-269645837
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be fixed by using NixOS's `filesystems` instead of systemd's `.mount` file. This way they will be toposorted correctly.
