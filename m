From: "thejh" <thejh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs: cannot see any files when mounting after upgrade
Date: Mon, 25 Jul 2016 20:41:51 +0000
Message-ID: <16766.c235078147@nixpkgs.nixlore.dev>
In-Reply-To: <16766@nixpkgs.nixlore.dev>
References: <16766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16766#issuecomment-235078147
X-GitHub-Login: thejh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I hadn't heard of that until now (and github notifications are sent with mailing-list-ish headers, so your @-mention didn't show up in my normal inbox - I only stumbled over the github notification now).

My fix is gone in upstream anyway, they decided to go with a less intrusive check in the mmap handler instead:

http://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commit/fs/ecryptfs?id=78c4e172412de5d0456dc00d2b34050aa0b683b5
http://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commit/fs/ecryptfs?id=f0fe970df3838c202ef6c07a4c2b36838ef0a88b
