From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: 1.20.0 -> 1.21.0
Date: Thu, 07 Apr 2016 21:56:40 +0000
Message-ID: <14523.c207107154@nixpkgs.nixlore.dev>
In-Reply-To: <14523@nixpkgs.nixlore.dev>
References: <14523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14523#issuecomment-207107154
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to trigger a build failure for uget:

```
checking for curl-config... /nix/store/0x6mwlvy3wp0zgph638kjq2v50nd9gxj-curl-7.47.1/bin/curl-config
./configure: 6341: ./configure.lineno: let: not found
./configure: 6342: ./configure.lineno: let: not found
configure: error: Requires libcurl version >= 7.19.1
builder for ‘/nix/store/fqyf2qx4gljl3vx6zldlhv45rim4zy4a-uget-2.0.5.drv’ failed with exit code 1
error: build of ‘/nix/store/fqyf2qx4gljl3vx6zldlhv45rim4zy4a-uget-2.0.5.drv’ failed
The invocation of "nix-build -A uget -A aria /home/travis/.nox/nixpkgs" failed
```

Perhaps @romildo knows more
