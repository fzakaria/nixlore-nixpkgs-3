From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock-pixeled: init at 1.1.0
Date: Tue, 16 May 2017 00:59:10 +0000
Message-ID: <25761.c301645227@nixpkgs.nixlore.dev>
In-Reply-To: <25761@nixpkgs.nixlore.dev>
References: <25761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25761#issuecomment-301645227
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script cannot find `scrot`, `convert`, and `i3lock` at runtime if these programs are not installed in user's environment. (And I believe `propagatedBuildInputs` do not help solve this problem)
I would probably use a wrapper and add necessary binaries to `$PATH` before the execution of i3lock-pixeled. (Not sure if this is the best solution)
