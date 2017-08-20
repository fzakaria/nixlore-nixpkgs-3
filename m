From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Handle submodules for type "either"
Date: Sun, 20 Aug 2017 08:21:37 +0000
Message-ID: <14053.c323571096@nixpkgs.nixlore.dev>
In-Reply-To: <14053@nixpkgs.nixlore.dev>
References: <14053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14053#issuecomment-323571096
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 This issue is fully solved, but this is a deliberate limitation of the `either` type.

You cannot use `either` with types which have the same representation.  Checking for submodules it is the same as matching one attribute set. There is no (cheap) way to do it here.

Moreover, this would be difficult to document, and thus confusing for the users.

If you want to do so, create 2 options, where each has a submodule type.
