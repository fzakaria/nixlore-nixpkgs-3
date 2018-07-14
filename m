From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Sat, 14 Jul 2018 16:13:49 +0000
Message-ID: <42838.c405033327@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-405033327
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experimenting a bit as I am trying to solve the initial issue. Without types, the code is hard to follow but  what I've come up with is something similar to the module system so that hopefully merging 
`{ DEBUG = option yes; }` and  `{ DEBUG =  yes; }` returns sthg like `{ DEBUG = option yes; }`.
So for instance yes is defined as `yes = { answer = "y"; }`. My fear is that I am recreating the module system so any hindsight would be nice.
