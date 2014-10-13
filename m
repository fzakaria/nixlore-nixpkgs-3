From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] PythonFull improvements
Date: Mon, 13 Oct 2014 19:45:00 +0000
Message-ID: <4495.c58944289@nixpkgs.nixlore.dev>
In-Reply-To: <4495@nixpkgs.nixlore.dev>
References: <4495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4495#issuecomment-58944289
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas can't actually do that. `pythonFullWithPkgs` has a dependency on `pythonPackages.recursivePthLoader` and putting that inside `python` interpreter creates inf. recursion. We can name it `pythonFullCreateEnv` if you'd like.
