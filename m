From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkOverridable: Use functors to allow overridable functions
Date: Mon, 12 Jan 2015 12:40:15 +0000
Message-ID: <5672.c69564139@nixpkgs.nixlore.dev>
In-Reply-To: <5672@nixpkgs.nixlore.dev>
References: <5672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5672#issuecomment-69564139
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand the motivation for this. I mean, you can just say

```
mkDerivation = args: super.mkDerivation (args // { jailbreak-cabal = ... });
```

right? So why is the `.override` needed?
