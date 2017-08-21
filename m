From: "donbright" <donbright@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Mon, 21 Aug 2017 02:28:20 +0000
Message-ID: <9415.c323632285@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-323632285
X-GitHub-Login: donbright
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat GL is not just used for interactive graphics, it is used to generate image files and also for regression testing of programs. VMs are often used for testing, and the hardware GL driver is irrelevant in such cases because you want to test the program itself without dealing with hardware, using software-only-rendering for GL should not involve any hardware-specific gpu drivers of any kind on any system. This is also good for virtual headless X systems like Xvfb or Xvnc when run on remote servers. 

(deleted my prev comment about mmap EPERM when copying files to /run, dont copy files to /run)

------
update
i just noticed that 

 /run requires root access

/run is **_not persistent across reboots_** https://wiki.debian.org/ReleaseGoals/RunDirectory
