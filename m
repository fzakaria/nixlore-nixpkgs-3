From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToString and mapAttrsToStringSep
Date: Wed, 13 Mar 2019 23:05:00 +0000
Message-ID: <57584.c472640360@nixpkgs.nixlore.dev>
In-Reply-To: <57584@nixpkgs.nixlore.dev>
References: <57584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57584#issuecomment-472640360
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you may be interested in https://github.com/NixOS/nixpkgs/pull/57091
With `combined`, you can do
```
combined mapAttrsToList attrs (name: value:
  ... blabla
)

combined "sep" mapAttrsToList attrs (name: value:
  ... blabla
)
```
