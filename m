From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: fix PATH issue
Date: Sat, 04 Jul 2015 15:29:10 +0000
Message-ID: <8636.c118523388@nixpkgs.nixlore.dev>
In-Reply-To: <8636@nixpkgs.nixlore.dev>
References: <8636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8636#issuecomment-118523388
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, so far I'm not quite sure why mount.crypt (the binary that is being patched) does not find mount/unmount in the first place. It _should_ call them through execvp, which _should_ search through the PATH environment variable. But somehow I could just get it to work by patching the source code.
So I'm not quite sure, yet, whether upstream is the right place for the change, or whether it is NixOS related.
