From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim-plugins: Added more vim plugins
Date: Tue, 25 Jun 2019 17:45:12 +0000
Message-ID: <56250.c505549727@nixpkgs.nixlore.dev>
In-Reply-To: <56250@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250#issuecomment-505549727
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you test it? Because when I run TabNine directly, it fails:
```
$ TabNine                                
result/bin/TabNine: command not found
```

You need to `patchelf` the binary to make it work in Nix. Look at `patchelf --help` and other packages in nixpkgs that use `patchelf` to see how you can use it.
