From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Thu, 21 Nov 2019 03:48:50 +0000
Message-ID: <73804.c556907600@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-556907600
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're talking about prime render offload, it'll need patches to nixpkgs since it hasn't been merged to master yet. The core patch for the feature is contained in https://github.com/NixOS/nixpkgs/pull/66601. I don't know how much you'll actually be suspending or hibernating but if you ever want to do those you probably want https://github.com/NixOS/nixpkgs/pull/73530 as well. There's also https://github.com/NixOS/nixpkgs/pull/73167 for the latest release for NVIDIA. For the "experimental" PM for Turing GPUs, you probably want to look here [1].

Also just a warning but I have no clue how this works with multiple GPUs since NVIDIA users are pretty sparse as is here and most of us only have an iGPU and dGPU so yeah.

[1] https://download.nvidia.com/XFree86/Linux-x86_64/440.26/README/dynamicpowermanagement.html

So uh, while I was typing this I kinda came to the realization that I assumed that render offload would only have 1 dGPU from my setup and that isn't really required but due to it, it wouldn't really work with multiple GPUs as of yet.
