From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Wed, 30 Dec 2026 17:43:14 +0000
Message-ID: <576743.c8229408514@nixpkgs.nixlore.dev>
In-Reply-To: <576743@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#issuecomment-8229408514
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im fine with the split. Here you go!

Split into three commits: mitos-unwrapped, helix, mitos.

The helix package itself doesnt change, only its update tooling, which steelix already shares. mitos needs two things from it: the exact grammar name from languages.toml (the script replaced _ with -, which cant be reversed), and --exclude for grammars that are disabled upstream or cant be fetched. The alternative would be a copy of the script in mitos.
