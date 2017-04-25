From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: preserve overrideScope on override
Date: Tue, 25 Apr 2017 11:05:35 +0000
Message-ID: <9336.c296996163@nixpkgs.nixlore.dev>
In-Reply-To: <9336@nixpkgs.nixlore.dev>
References: <9336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9336#issuecomment-296996163
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something isn't right: http://hydra.nixos.org/jobset/nixpkgs/haskell-updates. After b39964cec5d505c00196ff0983b9fe008aac8401 was added to the branch, `stack` is broken, apparently because the override

~~~
  stack = super.stack.overrideScope (self: super: {
    store-core = self.store-core_0_3;
    store = self.store_0_3_1;
  });
~~~

no longer works as before.
