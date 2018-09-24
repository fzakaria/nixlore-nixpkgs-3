From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: doc: implement #12542
Date: Mon, 24 Sep 2018 19:53:10 +0000
Message-ID: <46193.c424102957@nixpkgs.nixlore.dev>
In-Reply-To: <46193@nixpkgs.nixlore.dev>
References: <46193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46193#issuecomment-424102957
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I reproduced your error it with a minimal config with the above combination of options, so evaluation order is indeed buggy, fixed in #47293.

Now the question is what sets this combination of variables in your config. Do you include any profiles?

(In principle, I can "fix" this by simply disabling `showManual` if manual is not being generated, but that combination of options is semantically incorrect.)
