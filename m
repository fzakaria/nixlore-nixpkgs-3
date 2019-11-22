From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Fri, 22 Nov 2019 06:12:00 +0000
Message-ID: <73804.c557404822@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-557404822
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coreyoconnor I have tested with `sudo nvidia-smi`, it ended up working.

So what happened is that `nvidia-smi` first showed only 3/4.

Then I ran `sudo nvidia-smi`, and I ended up with 4/4 GPUs.

Then subsequent runs of `nvidia-smi` shows 4/4 GPUs without the need of `sudo`.

That's really strange. So what's causing this problem? I should also mention that `nvidia-smi` seems to lag a bit, and on NixOS it's all P0 states, whereas on Ubuntu I get P8 states.
