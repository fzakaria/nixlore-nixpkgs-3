From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tomahawk Segmentation Fault on start
Date: Sat, 23 Sep 2017 07:47:28 +0000
Message-ID: <19238.c331617936@nixpkgs.nixlore.dev>
In-Reply-To: <19238@nixpkgs.nixlore.dev>
References: <19238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19238#issuecomment-331617936
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pjones: This might have to do with this:

```
ld: warning: libboost_system.so.1.55.0, needed by /nix/store/ng531agna9jxvsdvbk43lqnyaq6ljp69-lucene++-3.0.7/lib/liblucene++.so, may conflict with libboost_system.so.1.62.0
```

Can you try whether it works when you override tomahawk with boost155 (eg. `tomahawk.override { boost = boost155; }`)?
