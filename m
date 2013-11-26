From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey build problem
Date: Tue, 26 Nov 2013 20:51:01 +0000
Message-ID: <1279.c29332611@nixpkgs.nixlore.dev>
In-Reply-To: <1279@nixpkgs.nixlore.dev>
References: <1279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1279#issuecomment-29332611
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep, the only thing I changed it that i add 

configureFlags=[" --enable-threadsafe --with-system-nspr"] 

because otherwise cjs ( a part of cinnamon) cannot be build.

I added pthread in the buildinputs and dependencies but I see a error that pthread cannot be found.

This is a nixos 14.02 box
