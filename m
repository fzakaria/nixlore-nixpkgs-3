From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Tue, 19 Jun 2018 18:25:00 +0000
Message-ID: <39225.c398498175@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-398498175
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could bisect to the breaking kernel commit, if somebody could post a snippet how to override the kernel source to a local git checkout in the following context:
```
let linuxPkgs = pkgs.linuxPackagesFor (
  pkgs.linux_4_16.overrideOrSomeOtherCall { 
    src = /home/devel/linux-git-checkout; 
  }) 
in blabla
```
The above unfortunately isn't effective.
