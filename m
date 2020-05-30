From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can not rotate screen
Date: Sat, 30 May 2020 00:51:06 +0000
Message-ID: <87989.c636249738@nixpkgs.nixlore.dev>
In-Reply-To: <87989@nixpkgs.nixlore.dev>
References: <87989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87989#issuecomment-636249738
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think I located my problem, but I don't really have a satisfying solution. 
I use an amd gpu to output to these monitors, but I also have a nvidia gpu that I use just for computing stuff with cuda.

So my nixos configuration includes this 
```nix
{
services.xserver.videoDrivers = [
  "amdgpu"
  "nvidia"
];
}
```

after removing nvidia I am now able to rotate my screen, but of course I can't execute any cuda kernels any longer.
