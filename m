From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d -> No space left on device
Date: Sat, 23 Jan 2016 01:13:05 +0000
Message-ID: <12559.c174102505@nixpkgs.nixlore.dev>
In-Reply-To: <12559@nixpkgs.nixlore.dev>
References: <12559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12559#issuecomment-174102505
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
catch this error and output a more helpful message, suggest to delete files manually (for example from /tmp)
```

https://nixos.org/nixos/options.html
boot.tmpOnTmpfs
It should really be a default. I think most people are using that option and it also creates a positive side effect in that you do not have to clean /tmp. A shutdown or reboot will do it for you.

```
reduce file size that nix-collect-garbage -d has to write (i had 2,5 MB free and still got this)
```

If you mean 2.5MB, you really need a bigger disc more than you need this fixed.

```
catch this error and output a more helpful message, suggest to delete files manually (for example from /tmp)
```

I think the message is pretty clear.

```
reserve some free space in NixOS for critical tasks like this?
```

The expectation is that you install onto a partition of a sensible size. With 500GB drives being the minimum size shipped with personal computers since quite a while, having enough space to install NixOS is a non-issue. Unless of course you are installing as many operating systems as you can on to a physical hard disc. In which case; try hardware virtualisation instead.

Once NixOS is installed, the tendency is to use nix.gc.automatic and forget about garbage collection unless you have a reason not to, such as testing your changes against the unstable branch.
