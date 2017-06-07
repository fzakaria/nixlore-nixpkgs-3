From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.django cleanup
Date: Wed, 07 Jun 2017 06:28:40 +0000
Message-ID: <26397.c306699509@nixpkgs.nixlore.dev>
In-Reply-To: <26397@nixpkgs.nixlore.dev>
References: <26397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26397#issuecomment-306699509
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix ideally those derivations that rely on Django should specify which Django version they need, either as a comment or in code. We could introduce a `djangoOlder` like we have with `pythonOlder` so that dependents could write e.g. `disabled = djangoOlder "1.10";`.
