From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nc` doesnt' find system certificate store anymore
Date: Sun, 08 Sep 2019 17:50:08 +0000
Message-ID: <68286.c529226203@nixpkgs.nixlore.dev>
In-Reply-To: <68286@nixpkgs.nixlore.dev>
References: <68286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68286#issuecomment-529226203
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a bisect and it seems like dc193761a8ce3cb44aacffad76d47159d505429b broke it. I tested it with libressl_2_8 and libressl_3_0 additionally and those seems to be fine.

~~I toyed around a little bit and a patch like below seems to fix the issue for this particular version (they changed parts of this mechanism between 2.8 and 2.9).~~

Edit: dropped patch, to reduce confusion, as it didn't do nothing.
