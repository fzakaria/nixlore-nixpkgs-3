From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a bindAttrs to lib
Date: Tue, 26 Mar 2019 23:59:42 +0000
Message-ID: <58205.c476902288@nixpkgs.nixlore.dev>
In-Reply-To: <58205@nixpkgs.nixlore.dev>
References: <58205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58205#issuecomment-476902288
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh nameValuePair exists for `listToAttrs`, which is `builtins` BTW. Also, there is a minor difference in lazyness - ` { ... = ... }` is lazy in value and strict in key, but nameValuePair holds both name and value as lazy values. This helps when computing a key is costly, but I can't recall any real usage of this of top of my head.

Also you may be interested in this comment https://github.com/NixOS/nix/issues/2543#issuecomment-450100021 - a real usage of `nameValuePair`, which isn't easy to avoid. Dictionary comprehensions (proposed) would remove the need for `nameValuePair` here.

Agree about `mapAttrs'` - bindAttrs is a better primitive.
