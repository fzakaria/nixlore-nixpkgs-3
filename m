From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc looking for zoneinfo files in the wrong place; failing silently
Date: Fri, 26 Jul 2019 20:28:09 +0000
Message-ID: <65415.c515589000@nixpkgs.nixlore.dev>
In-Reply-To: <65415@nixpkgs.nixlore.dev>
References: <65415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65415#issuecomment-515589000
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this on my NixOS machine:

```
openat(AT_FDCWD, "/etc/zoneinfo/Europe/London", O_RDONLY|O_CLOEXEC) = 3
```

But this is probably because ```TZDIR=/etc/zoneinfo```. Does ```/etc/zoneinfo``` or ```/usr/share/zoneinfo``` exist on CentOS?
