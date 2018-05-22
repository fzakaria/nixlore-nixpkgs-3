From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: init at 0.1.1
Date: Tue, 22 May 2018 21:09:06 +0000
Message-ID: <40896.c391141508@nixpkgs.nixlore.dev>
In-Reply-To: <40896@nixpkgs.nixlore.dev>
References: <40896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40896#issuecomment-391141508
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just if you are curious why it failed even when disabling the sandbox:
nix uses a minimal sandbox even if `--option sandbox false` is passed. To disable it
an environment variable is needed.
https://github.com/NixOS/nix/blob/c717d8e3bd96db9a597e11f067585cf1aee50a40/src/libstore/build.cc#L2818
