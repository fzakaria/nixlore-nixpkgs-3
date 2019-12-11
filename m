From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/sshd: disable openFirewall by default
Date: Wed, 11 Dec 2019 14:39:08 +0000
Message-ID: <75454.c564573908@nixpkgs.nixlore.dev>
In-Reply-To: <75454@nixpkgs.nixlore.dev>
References: <75454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75454#issuecomment-564573908
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consensus up to now was that sshd was the only exception allowed to open a firewall port automatically.
Without it, it would be too easy for a user to lock himself out of a machine. Especially on a server machine deployed "in the cloud" with no other access to it (no recovery console or remote management).

If we were to disable that, I'm sure we would receive another PR to re-enable it pretty quickly.

Instead, maybe there is some doc to enhance to emphasize that the first things a concerned admin should do after a NixOS install is to look at and review the sshd config.
