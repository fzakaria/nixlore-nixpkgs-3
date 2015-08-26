From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce default value for "binary-caches-parallel-connections" from 150 to 40
Date: Wed, 26 Aug 2015 11:40:40 +0000
Message-ID: <9453.c134958388@nixpkgs.nixlore.dev>
In-Reply-To: <9453@nixpkgs.nixlore.dev>
References: <9453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9453#issuecomment-134958388
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pesterhazy: these connections to download _.narinfo are *not_ persistent, I believe. I think it's one query per connection so the server can handle the queries in parallel. I'm not knowledgeable in these matters, but I guess it's only http2 that can handle multiple parallel requests in one connection (well, maybe spdy can already).
