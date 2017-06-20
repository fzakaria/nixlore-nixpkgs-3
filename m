From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Tue, 20 Jun 2017 05:44:27 +0000
Message-ID: <26668.c309650785@nixpkgs.nixlore.dev>
In-Reply-To: <26668@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#issuecomment-309650785
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq That's a good piece of feedback! I am not sure how this can be done better.

I see two problems:
- if you override `beam.interpreters.erlang` it should switch `beam.packages.erlang` to the same version automagically (this is probably fixable by adding a fixpoint inside `beam` itself);
- the fact that you need to manually go first into `beam`, then into `interpreters` to do the override of `beam.interpreters.erlang` is a bit ugly - I suspect some sort of override function can be added inside `beam` to make this easier.

I will take a look sometime this week.
