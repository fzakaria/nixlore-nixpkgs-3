From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libeatmydata binary does not work
Date: Mon, 06 Jul 2015 15:33:19 +0000
Message-ID: <8665.c118894680@nixpkgs.nixlore.dev>
In-Reply-To: <8665@nixpkgs.nixlore.dev>
References: <8665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8665#issuecomment-118894680
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this error as well. I am really sure whats going on. Adding eatmydata's bin directory to PATH seems to work, but I am not sure why it is attempting to call itself in the first place.

@srhb Can you try to add it to PATH like

`PATH=/nix/store/*-libeatmydata-*/bin:$PATH eatmydata echo`

and test if this does the correct thing?
