From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Wed, 22 Jun 2016 04:51:54 +0000
Message-ID: <16356.c227642731@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-227642731
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl do you have an idea how to make `systemctl --user daemon-reload` work for root? The current script fails with this output:

```
machine: running command: systemctl --no-pager show 'multi-user.target'
machine: exit status 0
machine: must succeed: systemctl --user daemon-reload
machine# Failed to connect to bus: No such file or directory
machine: exit status 1
machine: output: 
error: command `systemctl --user daemon-reload' did not succeed (exit code 1)
command `systemctl --user daemon-reload' did not succeed (exit code 1)
cleaning up
```
