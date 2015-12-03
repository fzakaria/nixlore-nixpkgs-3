From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GNU apparently modified bash patch 042.
Date: Thu, 03 Dec 2015 08:01:35 +0000
Message-ID: <11424.c161545282@nixpkgs.nixlore.dev>
In-Reply-To: <11424@nixpkgs.nixlore.dev>
References: <11424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11424#issuecomment-161545282
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, pushed to staging. For reference, the diff between the patches is:

```
        }
-*** ../bash-4.3-patched/parse.y        2015-05-18 19:27:05.000000000 -0400
+*** ../bash-4.3-patched/y.tab.c        2015-05-18 19:27:05.000000000 -0400
 --- y.tab.c    2015-06-29 10:59:27.000000000 -0400
```

i.e. it fixes patching `parse.y` into `y.tab.c`.
