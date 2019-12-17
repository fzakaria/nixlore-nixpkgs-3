From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kresd: Unified listen declarations
Date: Tue, 17 Dec 2019 11:48:13 +0000
Message-ID: <75803.c566508236@nixpkgs.nixlore.dev>
In-Reply-To: <75803@nixpkgs.nixlore.dev>
References: <75803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75803#issuecomment-566508236
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `::` and `0.0.0.0` for wildcards.

Related caveats:
- Using one socket for both IPv4 and IPv6 (which is what `53` does IIRC) can confuse some modules that take action according to client's address if it's IPv4.
- Using wildcards [can cause issues](https://gitlab.labs.nic.cz/knot/knot-resolver/issues/173) in case there are multiple source addresses usable back towards the client.  (That normally doesn't happen, unless you e.g. use `127.0.0.2`.)
