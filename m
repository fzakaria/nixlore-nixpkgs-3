From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudioWrapper is broken
Date: Wed, 10 Jan 2018 15:57:25 +0000
Message-ID: <33702.c356645713@nixpkgs.nixlore.dev>
In-Reply-To: <33702@nixpkgs.nixlore.dev>
References: <33702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33702#issuecomment-356645713
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problems seems to be due to qt being missing in $PATH for rstudioWrapper.
The command:
```
diff <(nix-shell -p rstudio --run env) <(nix-shell -p rstudioWrapper --run env) | grep "PATH"
```
shows that `/nix/store/x5c1z4v2kyxwl2dgh7r08jq2zxsaar02-qt-5.9.1/bin` is on the $PATH for rstudio, but not for rstudioWrapper.
Interestingly enough, installing rstudio via: `nix-env -iA nixpkgs.rstudio` also installs all kinds of `qt` commands like `qmake`, but `rstudioWrapper` doesn't.
