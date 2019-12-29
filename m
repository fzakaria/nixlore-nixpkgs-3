From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vagrant broken by rubygems 3.1.2 upgrade: uninitialized constant I18n::Config (NameError)
Date: Sun, 29 Dec 2019 02:34:57 +0000
Message-ID: <76629.c569468190@nixpkgs.nixlore.dev>
In-Reply-To: <76629@nixpkgs.nixlore.dev>
References: <76629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76629#issuecomment-569468190
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I note that the `vagrant --version` “smoke test” in `installCheckPhase` was not sufficient to catch this problem, although `vagrant version` would have. Perhaps `HOME="$(mktemp -d)" vagrant init --output - > /dev/null` would be even better?
