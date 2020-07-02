From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add proper descriptions to some `settings` option types
Date: Thu, 02 Jul 2020 12:14:04 +0000
Message-ID: <88828.c652969924@nixpkgs.nixlore.dev>
In-Reply-To: <88828@nixpkgs.nixlore.dev>
References: <88828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88828#issuecomment-652969924
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After implementing the parenthesised descriptions I found a couple more offenders.
On second thought, a first class `oneOrMore` type could still be useful if we provide a better description than the defeault. If the subtype is complex enough, I think
```
Type: one or a list of (one of [ string, signed integer, boolean ])
```
is better than the default
```
either (one of [ string, signed integer, boolean ]) or (list of (one of [ string, signed integer, boolean ]))
```
