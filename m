From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Wed, 04 May 2016 02:50:57 +0000
Message-ID: <15095.c216729706@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216729706
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if it's so much confusing as it is unhelpful (can't imagine someone will want to do makeObject (self: /_..._/ self.override /_..._/)).

You can make that sort of nonsense impossible my moving the `override` attribute out of the fixpoint:

```
let construct = rattrs: fix rattrs // {override = f: construct (extends f rattrs)}
in construct
```
