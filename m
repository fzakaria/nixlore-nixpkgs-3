From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Increase nix-instantiate heap size in eval-release.sh
Date: Thu, 29 Nov 2018 00:32:43 +0000
Message-ID: <50990.c442659620@nixpkgs.nixlore.dev>
In-Reply-To: <50990@nixpkgs.nixlore.dev>
References: <50990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50990#issuecomment-442659620
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting it to a higher value by default is probably reasonable, but it should still be overridable. eg.

```bash
export GC_INITIAL_HEAP_SIZE=${GC_INITIAL_HEAP_SIZE:-2000000000}
```
