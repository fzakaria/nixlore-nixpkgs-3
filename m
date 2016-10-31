From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby depends on gcc at runtime (through groff)
Date: Mon, 31 Oct 2016 19:23:40 +0000
Message-ID: <20027.c257393834@nixpkgs.nixlore.dev>
In-Reply-To: <20027@nixpkgs.nixlore.dev>
References: <20027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20027#issuecomment-257393834
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems questionable whether `ruby -> groff` is actually useful:

```
$ grep vc0ypk63yjcfhwmkpggnjc7cqqywz98c -R ./result/
./result/lib/ruby/2.3.0/x86_64-linux/rbconfig.rb:  CONFIG["NROFF"] = "/nix/store/vc0ypk63yjcfhwmkpggnjc7cqqywz98c-groff-1.22.3/bin/nroff"
```
