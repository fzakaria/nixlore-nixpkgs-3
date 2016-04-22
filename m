From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monitor.nixos.org is outdated since quite some time
Date: Fri, 22 Apr 2016 14:17:44 +0000
Message-ID: <12703.c213445504@nixpkgs.nixlore.dev>
In-Reply-To: <12703@nixpkgs.nixlore.dev>
References: <12703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12703#issuecomment-213445504
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah makes sense, we don't want too much churn.
In a lot of cases we could deduce the meta.repositories.git from the source. What about something like this: https://github.com/zimbatm/nixpkgs/commit/f28f0132d0428b7461ec25c1bb01a215e56665e2 and then tweak mkDerivation so that the meta field is `src.meta // meta` ?
