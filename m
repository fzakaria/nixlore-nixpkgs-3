From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix steam on x86_64
Date: Sun, 15 Jun 2014 13:29:37 +0000
Message-ID: <2355.c46115776@nixpkgs.nixlore.dev>
In-Reply-To: <2355@nixpkgs.nixlore.dev>
References: <2355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2355#issuecomment-46115776
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for testing this on a 32bit system.

Steam works on 32bit systems without any problems but you will need these patches on a 64bit system. There are these two problems with the current install script:
- The current chrootenv installs a 32bit only environment, while steam will install both 32bit and 64bit binaries. As expected the 64bit binaries will fail on start due missing libraries. Further the env will be a wild mix of 32bit and 64bit libraries since some packages like gcc put their 32 and 64bit libs in different locations than the old build script expects.
- Steam itself won't start/bootstrap correctly because it is a 32bit binary and it is using ldd to figure out if you are missing dependencies. Sadly ldd is currently broken on 64bit system for 32bit binaries. #2354 provides a fix for that.

As pointed out in my initial comment I haven't tested this on i686. I have just added another patch, it would be great if you could test this on your system.
