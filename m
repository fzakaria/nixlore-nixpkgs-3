From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Fetch sources
Date: Mon, 12 Feb 2018 17:26:24 +0000
Message-ID: <34755.c364997380@nixpkgs.nixlore.dev>
In-Reply-To: <34755@nixpkgs.nixlore.dev>
References: <34755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34755#issuecomment-364997380
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like fetchSource could just be a lib function since it's not depending on stdenv. How about:
`lib.select attrs key` and `lib.selectSystem {}`. The only issue is that it assumes that the return value is an attrset and is okay to override the `selections` keys, not sure what to do about that.
