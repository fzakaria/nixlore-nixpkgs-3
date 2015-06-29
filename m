From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All stdenvs should have a generic libc attribute
Date: Mon, 29 Jun 2015 15:13:49 +0000
Message-ID: <6221.c116726423@nixpkgs.nixlore.dev>
In-Reply-To: <6221@nixpkgs.nixlore.dev>
References: <6221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6221#issuecomment-116726423
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm using <linux-3. RHEL 5 uses kernel 2.6.16 and is supported until 2017. But there's a difference between deprecating something early and ignoring some thing new. Musl is an up-and-coming C library that just reached 1.0 last year. There's already a distro based on it, alpine linux. There's some areas where glibc can't compete. One is embedded systems. All of the build systems for embedded systems give you the option to use musl or uclibc because they are lightweight and often there's only a single (old) kernel that's been patched to support a given microcontroller. Another area where glibc is horrible is binary distribution of commercial software. You pretty much have to assume corporate and scientific computing environments are sticking with RHEL 5 vintage machines. (Maybe they moved to RHEL 6 with kernel 2.6.32, supported until 2020!) You really don't want your binaries to be closely coupled to a kernel. But you do want your libc to be stable and correct. I predict that in coming years, software vendors will adopt musl across the board. Glibc made a bad decision to toss backwards compatibility and it's way easier to ship a 7 MB musl libc with your software which you know will work with any kernel.
