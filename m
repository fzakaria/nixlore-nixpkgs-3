From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: refactor to generalize Erlang/OTP derivations
Date: Sun, 11 Jun 2017 12:18:58 +0000
Message-ID: <26381.c307625641@nixpkgs.nixlore.dev>
In-Reply-To: <26381@nixpkgs.nixlore.dev>
References: <26381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26381#issuecomment-307625641
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 That's this line:
https://github.com/NixOS/nixpkgs/pull/26381/files#diff-2b1b48d1f8b621ebb9fbae7dfc03bb6eR20

Previously Basho Erlang fork would require another Erlang to be already installed so that the `diameterc` script runs correctly during build phase.

There are three options:
- disable diameterc use somehow (not sure if it is necessary in practice);
- use anotehr erlang when building basho erlang fork (as it used to be);
- find a way to predict where erlang build phase would put escript script.

I think I have found a solution using the last option. Can you retest?
