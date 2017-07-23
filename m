From: "kingarrrt" <kingarrrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.setuptools_scm: 1.15.0 -> 1.15.6
Date: Sun, 23 Jul 2017 10:58:04 +0000
Message-ID: <25581.c317244910@nixpkgs.nixlore.dev>
In-Reply-To: <25581@nixpkgs.nixlore.dev>
References: <25581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25581#issuecomment-317244910
X-GitHub-Login: kingarrrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking again, the `propagatedBuildInputs` get put on `PYTHONPATH`, but `setuptools_scm` should only ever be referenced in `buildInputs`, so this won't be an issue I think?

I've just reviewed usage of `setuptools_scm` and fixed the instances where it is referenced in `propagatedBuildInputs`.
