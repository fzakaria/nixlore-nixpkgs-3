From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Tue, 31 Dec 2019 06:53:50 +0000
Message-ID: <75031.c569876361@nixpkgs.nixlore.dev>
In-Reply-To: <75031@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-569876361
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this thoroughly now and am using this branch for my new deployment tool at https://github.com/Infinisil/nixoses which I'm using in my system config https://github.com/Infinisil/system

I removed the parts about making `getSubModules` be able to depend on the definitions, as it doesn't seem to be needed. I also added a new commit that allows using paths as submodules directly, as in `the-sub.option = ./path/to/module`.

The only thing left to do is to write some tests.
