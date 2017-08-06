From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running LXD > 2.3 on NixOS
Date: Sun, 06 Aug 2017 11:09:47 +0000
Message-ID: <27967.c320500256@nixpkgs.nixlore.dev>
In-Reply-To: <27967@nixpkgs.nixlore.dev>
References: <27967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27967#issuecomment-320500256
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, @mt-caret. Thanks for your input.

> I think (but I'm far from sure) that lxd init with appropriate answers sets up lxdbr0 for you.

It definitely does that on Ubuntu and probably would on NixOS as well, but to get `lxd init` to work I need to figure out how to fix `missing the required "storage" API extension` error. I guess it has something to do with ZFS. I've tried adding this to my configuration:

```nix
{
  boot.supportedFilesystems = [ "zfs" ]; 
}
```

but it did not help.

Also - although I'll be happy to get it working by any means - executing `lxd init` doesn't seem very *NixOS-like*. Maybe it's a misconception on my side, but isn't NixOS all about declarative configuration?
