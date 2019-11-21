From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Minimal: 3.7.4 -> 3.7.5
Date: Thu, 21 Nov 2019 19:41:41 +0000
Message-ID: <73824.c557241314@nixpkgs.nixlore.dev>
In-Reply-To: <73824@nixpkgs.nixlore.dev>
References: <73824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73824#issuecomment-557241314
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Urgh - this was not `python3.override` on purpose (from 99e6ca2bdc58eb70eed9a75854872f8b02fb5930):

```
    We can't just use python3.override, as things like
    python3Minimal.withPackages would pass the wrong python derivation into
    these modules.
```
