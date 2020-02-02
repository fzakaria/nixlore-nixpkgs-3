From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.btrfs.autoScrub: running scrub prevents system suspend
Date: Sun, 02 Feb 2020 15:53:10 +0000
Message-ID: <79086.c581148489@nixpkgs.nixlore.dev>
In-Reply-To: <79086@nixpkgs.nixlore.dev>
References: <79086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79086#issuecomment-581148489
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service probably needs `Conflicts=suspend.target sleep.target` and the other suspend related targets.
