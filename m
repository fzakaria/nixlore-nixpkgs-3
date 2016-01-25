From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hyperlinkSource = false` doesn't seem to be working
Date: Mon, 25 Jan 2016 10:52:26 +0000
Message-ID: <12567.c174468635@nixpkgs.nixlore.dev>
In-Reply-To: <12567@nixpkgs.nixlore.dev>
References: <12567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12567#issuecomment-174468635
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But if hscolour isn't run, shouldn't it not need to be built either?

The generic builder does not reference `hscolour` if `hyperlinkSource` is `false`. If it gets built anyway, then probably some other build is still using it.

> How about instead always using the booting package set's hscolour?

I'd rather not make that change in Nixpkgs, because it feels wrong for the default builder to use a version of `hscolour` outside of the package set it's building. This behavior would certainly surprise me as a user. But in your particular setup you _can_ pass any `hscolour` you'd like using the override I mentioned in my previous message.
