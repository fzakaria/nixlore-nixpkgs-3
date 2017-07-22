From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 1.3.3 -> 2016.12
Date: Sat, 22 Jul 2017 13:02:34 +0000
Message-ID: <26680.c317182357@nixpkgs.nixlore.dev>
In-Reply-To: <26680@nixpkgs.nixlore.dev>
References: <26680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26680#issuecomment-317182357
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK looks like I'm missing some env var to be set; I can launch it successfully like this:

```
LD_LIBRARY_PATH=/usr/lib/nvidia-375 QT_QPA_PLATFORM_PLUGIN_PATH=/nix/store/rbjqcm462frk7qqydcij91gxk3m6md8w-qtbase-5.9.0-bin/lib/qt-5.9/plugins/ /nix/store/r5bj4xzkz0nynznwmsgh2yia0bgz5x1h-meshlab-2016.12/bin/meshlab
```

So it seems like I'm missing `QT_QPA_PLATFORM_PLUGIN_PATH`.
