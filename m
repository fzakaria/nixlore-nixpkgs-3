From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fix haskellPackages.c2hsc tests: Cannot find executable '/usr/bin/gcc'
Date: Thu, 04 Jul 2019 18:43:15 +0000
Message-ID: <63764.c508555621@nixpkgs.nixlore.dev>
In-Reply-To: <63764@nixpkgs.nixlore.dev>
References: <63764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63764#issuecomment-508555621
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is the current c2hsc looks for `/usr/bin/gcc` only, nowhere else. So that needs to be substituted out or fixed upstream before anything will work.
