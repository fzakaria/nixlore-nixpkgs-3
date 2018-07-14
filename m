From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: fix enableStatic option to do what it says
Date: Sat, 14 Jul 2018 18:09:09 +0000
Message-ID: <43497.c405040313@nixpkgs.nixlore.dev>
In-Reply-To: <43497@nixpkgs.nixlore.dev>
References: <43497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43497#issuecomment-405040313
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this was fixed similarly by @shlevy ( af315bb6c82200dcc0a7cf4111126c1c3fd67b7e ) -- although that makes the `libtinfo` link which I didn't here so looks like this is not needed :).

I was looking at using ncurses' ability to create libtinfo itself (see INSTALL docs, IIRC `--with-termlib`) but that generates split libraries which is just fine for static but for shared might be less desired.
