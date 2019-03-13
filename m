From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gohufont: 2.0 -> 2.1
Date: Wed, 13 Mar 2019 10:24:15 +0000
Message-ID: <56707.c472364195@nixpkgs.nixlore.dev>
In-Reply-To: <56707@nixpkgs.nixlore.dev>
References: <56707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56707#issuecomment-472364195
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the gzipping part and it seems reproducible now.
I don't understand why: there are many fixed-output derivations using gzip, so it's supposedly deterministic... unless there is a bug triggered by these particular files.
Debian [reported](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=647522) this issue in the past but it has been fixed, maybe it's a new incarnation of it.
