From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Handle submodules for type "either"
Date: Sun, 20 Mar 2016 13:11:44 +0000
Message-ID: <14053.c198929120@nixpkgs.nixlore.dev>
In-Reply-To: <14053@nixpkgs.nixlore.dev>
References: <14053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14053#issuecomment-198929120
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I think this makes more sense and we should also ensure that `either` will bail out with an error if someone tries to use it in conjunction with a submodule, because right now `either foo submodule` doesn't typecheck the submodule at all and pretty much functions like `either foo attrs` or `either foo function`.
