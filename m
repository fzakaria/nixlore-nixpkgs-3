From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many of our NixOS services run as root and shouldn't
Date: Sun, 02 Oct 2016 17:10:37 +0000
Message-ID: <11908.c250982365@nixpkgs.nixlore.dev>
In-Reply-To: <11908@nixpkgs.nixlore.dev>
References: <11908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11908#issuecomment-250982365
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For services that support it, using socket activation (e.g. with systemd) is a really nice way to let a process use a port < 1024 (systemd will bind the port and spawn children on each connection).

I don't see why this restriction "makes things worse", so I would not want to disable it. E.g., I wouldn't want a rogue process to be able to bind on port 22! (Of course it's best to pin sshd servers' host keys to verify their identities via e.g. `UserKnownHostsFile`, but this is another good layer of defense.)
