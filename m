From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Sat, 23 Nov 2019 09:56:08 +0000
Message-ID: <73804.c557783800@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-557783800
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to change back xserver.videoDrivers = [ "intel" "nvidia" ]; in order to even get the nvidia-smi command.

Somewhat unrelated but I had to do something similar to get my nvidia card working on my laptop, I even updated the wiki page at https://nixos.wiki/wiki/Nvidia to reflect this.

I was getting the exact same error, i.e.

```
Fatal server error:
(EE) no screens found(EE)
(EE)
```

It seems like unless you have `intel` nixos can't even detect any screens. Maybe we should make a bug report about this topic?
