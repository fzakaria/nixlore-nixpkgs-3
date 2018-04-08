From: "fkorotkov" <fkorotkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mktemp from coreutils doesn't work on darwin
Date: Sun, 08 Apr 2018 02:27:54 +0000
Message-ID: <38578.c379514154@nixpkgs.nixlore.dev>
In-Reply-To: <38578@nixpkgs.nixlore.dev>
References: <38578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38578#issuecomment-379514154
X-GitHub-Login: fkorotkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer yeah, that will work, but `mktemp` is invoked by `xcodebuild` which I don't have control of. I'm trying to run `xcodebuild` within `nix` for CI purposes.

I probably should add "as expected" to the title of the issue, since darwin's mktemp works differently:

```
fedor-mbp $: nix-shell --packages coreutils --run "/usr/bin/mktemp -d -t foo"
/var/folders/_r/wmcjfw296f56jrysrxtrx7sc0000gn/T/foo.2gpdXjVm
```

That was particularly surprising for me since `coreutils` is in the path by default and it took me a while to figure out that the error that I've seen was caused by a different `mktemp`. I'm not sure what is the right thing to do here 🤷‍♂️  At least there should be a workaround or maybe a package with darwin's `mktemp` so people can use it.
