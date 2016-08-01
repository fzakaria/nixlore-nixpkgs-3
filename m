From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxtest: init at 4.4
Date: Mon, 01 Aug 2016 15:00:50 +0000
Message-ID: <17416.c236606658@nixpkgs.nixlore.dev>
In-Reply-To: <17416@nixpkgs.nixlore.dev>
References: <17416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17416#issuecomment-236606658
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi: cxxtest is a python module + a python script (cxxtestgen). Using wrapPython, wraps cxxtestgen in a shell script but cmake config for cxxtest still calls cxxtestgen using the python interpreter, hence the patch. I know this patch is a hack; maybe I can wrap the shell wrap in another python script and cancel the patch if you think it's a better solution.
