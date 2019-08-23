From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: 1.0.6 -> 1.0.8
Date: Fri, 23 Aug 2019 10:17:57 +0000
Message-ID: <65029.c524260435@nixpkgs.nixlore.dev>
In-Reply-To: <65029@nixpkgs.nixlore.dev>
References: <65029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65029#issuecomment-524260435
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd, I thought gcc was an alias on darwin.

The `Makefile` has `CC=gcc`. Is there a standard way to fix that? The following works but seems a bit kludgy:
```
  preBuild = "export _CC=$CC";

  buildFlags = [ "-f Makefile-libbz2_so" "CC=$(_CC)" ];
```
