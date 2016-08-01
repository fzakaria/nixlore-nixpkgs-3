From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Mon, 01 Aug 2016 11:45:15 +0000
Message-ID: <16752.c236558979@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-236558979
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to debug this, but I imagine it's related to the recurseIntoAttrs and how the 'jdk' attribute is inherited from an outer scope, rather than being a direct function argument to the inner mkDerivation. As the expression is written on current master, I think the override must be applied on the ideas attrset itself, and it will override all of the ideas packages.
