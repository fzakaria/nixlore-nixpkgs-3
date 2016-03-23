From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] znapzend: added
Date: Wed, 23 Mar 2016 18:38:42 +0000
Message-ID: <14045.c200488202@nixpkgs.nixlore.dev>
In-Reply-To: <14045@nixpkgs.nixlore.dev>
References: <14045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14045#issuecomment-200488202
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, attrsets are non-recursive, and the value of one attribute cannot refer to another attribute in the set. The `rec` keyword is like doing `let self = { key1 = "val1"; key2 = self.key1; }; in self`.
