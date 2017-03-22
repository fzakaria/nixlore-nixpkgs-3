From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container.pl has overly strict sanity checks
Date: Wed, 22 Mar 2017 14:18:18 +0000
Message-ID: <15089.c288412610@nixpkgs.nixlore.dev>
In-Reply-To: <15089@nixpkgs.nixlore.dev>
References: <15089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15089#issuecomment-288412610
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've allowed `_` but technically one can use quotes in the container name in the declarative configuration which would allow any character so the check is still needed and you can still create invalid container names. This would have to be checked in the nixos config evaluation.
