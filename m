From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: fix broken build (=> fixes goldendict)
Date: Sat, 01 Feb 2020 13:04:30 +0000
Message-ID: <79009.c581028387@nixpkgs.nixlore.dev>
In-Reply-To: <79009@nixpkgs.nixlore.dev>
References: <79009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79009#issuecomment-581028387
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before #76804 we had

```
makeFlags = [ "LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$(CURDIR)/src" ]
```

which was expanded by Make (I just checked!) to

```
LD_LIBRARY_PATH=D_LIBRARY_PATH:/build/OpenCC-ver.1.0.5/build/src
```

because Make treated `$L` as an empty one-character variable. And the initial value of `$LD_LIBRARY_PATH`, even if it were to be used, is empty for this build. Perhaps the simplest solution is to just overwrite it completely:

```
makeFlags = [ "LD_LIBRARY_PATH=$(CURDIR)/src" ]
```
