From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Wed, 20 Nov 2019 17:13:34 +0000
Message-ID: <73804.c556120931@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-556120931
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue as well. Looks to be a permissions issue on my system.

@CMCDragonkai can you try `sudo nvidia-smi` vs `nvidia-smi`? On my system `sudo` always reports the correct number of GPUs.

Probably related are udev failures:

~~~
Invalid value "/nix/store/wd1jazzawjk4w1d31ism7fm7vdg4ma9l-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidia-uvm c $(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'" for RUN (char 102: invalid substitution type), ignoring, but please fix it.
~~~

That does looks like a rule that, if skipped, would result in this behaviour.
