From: "rajivr" <rajivr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.stgit: Fix broken package.
Date: Thu, 23 Apr 2020 02:18:54 +0000
Message-ID: <84198.c618137304@nixpkgs.nixlore.dev>
In-Reply-To: <84198@nixpkgs.nixlore.dev>
References: <84198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84198#issuecomment-618137304
X-GitHub-Login: rajivr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering it this change will be ported back to 20.03 release? I just found a bug with `stgit` package that required me to apply the following `overriedAttr`. 

```
oldAttrs: {
  postInstall = ''
    mkdir -p "$out/etc/bash_completion.d/"
    ln -s ../../share/stgit/completion/stgit.bash "$out/etc/bash_completion.d/"
  '';
}
```

Maybe we can also include this change in this pull request.
