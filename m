From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken Intel with or without Nvidia Configurations in unstable running XPS 15 9560
Date: Fri, 10 Apr 2020 07:45:51 +0000
Message-ID: <82819.c611921503@nixpkgs.nixlore.dev>
In-Reply-To: <82819@nixpkgs.nixlore.dev>
References: <82819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82819#issuecomment-611921503
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I'm wrong, but as far as I know, this is the expected behavior when using NVIDIA offload. NVIDIA is never shut down, it only enters a state of lower power consumption, only new GPUs are effectively shut down, and unless NVIDIA environment variables are invoked, processing is running at Intel. For reference: https://forum.manjaro.org/t/nvidia-offloading-not-powering-down-gpu/116633/3 .

If you want to use only Intel or NVIDIA you will need something like optimus-manager.
