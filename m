From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.ClusterSSH: init at 4.13.2
Date: Fri, 16 Nov 2018 01:39:20 +0000
Message-ID: <48857.c439252312@nixpkgs.nixlore.dev>
In-Reply-To: <48857@nixpkgs.nixlore.dev>
References: <48857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48857#issuecomment-439252312
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse, yes, I'm using it and it works for me. The code you linked is used to find xterm (or some other configured terminal), so the hardcoded paths would be used if it weren't found already in `$PATH`, i.e. it will not find it on NixOS and exit. I guess we could add `/run/current-system/sw/bin` to the hardcoded list, but I think it is sufficient to rely on `$PATH` being set properly and having the terminal in it.

Makes sense to me. In this situation you should avoid adding /run/current-system/sw/bin as it is always better to explicitly declare dependencies when you can, like this situation. Looking good.
