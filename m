From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.cleanTmpDir=true` removes files in /tmp too late
Date: Wed, 27 Sep 2017 16:42:51 +0000
Message-ID: <4825.c332582912@nixpkgs.nixlore.dev>
In-Reply-To: <4825@nixpkgs.nixlore.dev>
References: <4825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4825#issuecomment-332582912
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem occurs when you use the send-keys feature to send a LUKS key for an encrypted filesystem. Then you get a cycle in the unit dependency graph (since sshd depends on `local-fs.target` via `sysinit.target`, but the filesystems depend on sshd via `keys.target`).

However, we can probably just drop the systemd patch and if necessary relax the sshd dependencies in NixOps if any keys are specified.
