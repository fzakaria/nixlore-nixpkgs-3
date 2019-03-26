From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minetime: init at 1.4.12
Date: Tue, 26 Mar 2019 07:28:19 +0000
Message-ID: <56259.c476506090@nixpkgs.nixlore.dev>
In-Reply-To: <56259@nixpkgs.nixlore.dev>
References: <56259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56259#issuecomment-476506090
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had one remaining suspicion about at which levels `extraPkgs` is optional now. As it is now, this breaks #54696 with `called without required argument 'extraPkgs`.

This is because defaults are only bound locally, the captured args don't have them.
```
let f = args@{ x ? 42 }: args; in f {}
=> {} (and not { x = 42; })
```

To fix this, move the defaulting of `extraPkgs` to `wrapAppImage`.
