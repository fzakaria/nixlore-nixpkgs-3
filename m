From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mlmmj: fix newline problems with multiple lists
Date: Fri, 12 May 2017 16:07:47 +0000
Message-ID: <25741.c301118581@nixpkgs.nixlore.dev>
In-Reply-To: <25741@nixpkgs.nixlore.dev>
References: <25741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25741#issuecomment-301118581
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion the module needs to get a general rewrite. Right now it overwrites files in existing mailinglists in some cases, which is a big no-go.

Even though this commit adds checks for that, this only leads to non-determinism, which is probably even worse. We should never mix state and system config.
