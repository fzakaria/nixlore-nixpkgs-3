From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Fri, 23 Jun 2017 01:19:40 +0000
Message-ID: <26716.c310544544@nixpkgs.nixlore.dev>
In-Reply-To: <26716@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#issuecomment-310544544
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the issue with the incorrect Erlang version being loaded for Elixir. I am not sure if this is the best solution or not.

I am running `nix-build -A beam.packages.erlangR19.elixir-1_3 .` and it is building Elixir 1.3 for me (I tested to make sure I was getting the proper version). When I run `nix-shell -A beam.packakges.erlangR19.elixir-1_3 .` I seem to get Elixir 1.4.
