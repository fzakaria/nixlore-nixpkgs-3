From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos tries to start/stop "-.mount" target
Date: Thu, 18 Nov 2021 15:35:01 +0000
Message-ID: <4002.c972978078@nixpkgs.nixlore.dev>
In-Reply-To: <4002@nixpkgs.nixlore.dev>
References: <4002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4002#issuecomment-972978078
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.freedesktop.org/software/systemd/man/systemd-gpt-auto-generator.html

> systemd-gpt-auto-generator — Generator for automatically discovering and mounting root, /home/, /srv/, /var/ and /var/tmp/ partitions, as well as discovering and enabling swap partitions, based on GPT partition type GUIDs

we probably want to disable this completely so that only our declarative mount config is used (via systemd-fstab-generator)
