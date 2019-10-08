From: "vanceism7" <vanceism7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate acts the same as shut down
Date: Tue, 08 Oct 2019 17:16:24 +0000
Message-ID: <70548.c539614256@nixpkgs.nixlore.dev>
In-Reply-To: <70548@nixpkgs.nixlore.dev>
References: <70548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70548#issuecomment-539614256
X-GitHub-Login: vanceism7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I found this website: https://www.kernel.org/doc/Documentation/power/basic-pm-debugging.txt

I went through some of the basic hibernate tests using the `pm_test` file as described in the above. Basically, your computer goes through all the processes of hibernating without actually fully shutting down (it saves an image of current system state, and resumes from it, etc). All of these tests worked without any issue, so it seems that the actual problem has to do with the act of booting up.

I did notice the presence of some extra logs during the nixos startup sequence when booting back up from a hibernation. During `NixOS Stage 1`, these extra logs appear
```
nixos: recovering journal
nixos: Clearing orphaned inode (a bunch of numbers) (uid=1000, gid=100...)
```
There are 5 entries in the log for clearing orphaned inodes. Might that be related to the resume not working?
