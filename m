From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ettercap: fix pango not finding hb.h from harfbuzz
Date: Tue, 17 Dec 2019 03:38:01 +0000
Message-ID: <75789.c566365835@nixpkgs.nixlore.dev>
In-Reply-To: <75789@nixpkgs.nixlore.dev>
References: <75789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75789#issuecomment-566365835
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the the main thing is that most documentation says to do:
```
#include<hb.h>
```
but they publish the headers as $dev/include/harfbuzz/hb*

In their defense, the harfbuzz.pc correctly states the includedir, but a lot of packages seem to disregard this.
