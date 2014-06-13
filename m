From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Fri, 13 Jun 2014 21:39:42 +0000
Message-ID: <2821.c46063112@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-46063112
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into running everything as root a bit more; here's a nice image from [libcap-ng](https://people.redhat.com/sgrubb/libcap-ng/) that shows a little of how the bounding capability set restrictions might work: (Note though that users/shells allowed to use su or sudo should actually have unbounded privileges, and just lower their effective privileges, although programs they run might drop privileges).
![untitled](https://cloud.githubusercontent.com/assets/322214/3274309/9696fcde-f32d-11e3-9726-98433868f420.png)
So it looks like the kernel support is in fact there, in terms of capabilities, mount namespaces, etc.. In user space, though systemd has [options](http://www.freedesktop.org/software/systemd/man/systemd.exec.html#CapabilityBoundingSet=) for setting capabilities and mounts on services, it hard-codes ["don't be mean to root"](http://cgit.freedesktop.org/systemd/systemd/commit/?id=f7dc3ab9f43b67abcbd34062b9352ab42debec49) in a few places, so I'm guessing it will need a few patches. libcap has a PAM module, so user permissions and stuff should work, or I guess systemd can handle that too (https://github.com/NixOS/nixpkgs/issues/1689).
