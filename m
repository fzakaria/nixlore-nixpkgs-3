From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphite: web and api module do not work
Date: Fri, 11 Mar 2016 13:58:19 +0000
Message-ID: <12467.c195374926@nixpkgs.nixlore.dev>
In-Reply-To: <12467@nixpkgs.nixlore.dev>
References: <12467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12467#issuecomment-195374926
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick follow-up. I found that `graphiteApi and`graphiteWeb` themself have dependencies which are not included when you simply set the PYTHONPATH to their respective directories. 
To fix it i used same technique as in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/bepasty.nix#L107 (a module i maintain) to include all recursive python dependencies.

i will submit a pull request for the changes shortly so do not bother with it.

Regards
