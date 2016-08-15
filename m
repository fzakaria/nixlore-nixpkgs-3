From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building util-linux-2.28 on a grsecurity kernel fails at chmod
Date: Mon, 15 Aug 2016 20:57:19 +0000
Message-ID: <17501.c239926807@nixpkgs.nixlore.dev>
In-Reply-To: <17501@nixpkgs.nixlore.dev>
References: <17501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17501#issuecomment-239926807
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm, I think I am confused actually. Based on what @vcunat said above, the setuid permission being set is subsequently stripped from the executable by nix anyway when it installed into the store.

Given that, isn't this a case of the util-linux build script trying to do something privileged that it doesn't even need to do? And if so, would it be better for everyone if this were fixed upstream?
