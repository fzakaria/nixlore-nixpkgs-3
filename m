From: "j-steinbach" <j-steinbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Sun, 13 Feb 2022 12:50:43 +0000
Message-ID: <80936.c1038090986@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1038090986
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lapp0 For the kernel I simply use the latest one: `boot.kernelPackages = pkgs.linuxPackages_latest;` I don't know how this option exactly works, but `uname` results in `Linux 5.16.3 #1-NixOS SMP PREEMPT x86_64 GNU/Linux`.

For the nvidia drivers package name I don't understand what you want to know. All I have set is the `services.xserver.videoDrivers = [ "nvidia"]`, as mentioned above. This results in `nvidia-smi`: ` NVIDIA-SMI 495.46       Driver Version: 495.46       CUDA Version: 11.5  ` 

To be sure, I also `rg`'ed both "kernel" and "nvidia", and those are the only lines I could find.

Mabe the _flake inputs_ are also interesting. Here I specify `inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";`
