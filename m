From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: initialize
Date: Fri, 10 Feb 2017 17:51:11 +0000
Message-ID: <22634.c279014953@nixpkgs.nixlore.dev>
In-Reply-To: <22634@nixpkgs.nixlore.dev>
References: <22634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22634#issuecomment-279014953
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I have just been told about https://github.com/NixOS/nixpkgs/pull/11505 and https://github.com/NixOS/nixpkgs/pull/12912 . Compared to the first one, it avoids non-determinism, and compared to the second one, it is way shorter.

The aim is that it makes services using this as a backend (like nginx could, by default) avoid having to bother about cleaning up the state when the dhparams are no longer needed.

That said, it can be deemed useless, and given the current status of the two other PRs, it wouldn't be surprising, but I think if at least 4 persons have a use for it (only counting people who post on github, with the authors of 3 PRs and an issue) it may actually be used?
