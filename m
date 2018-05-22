From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] db dependees: fix regression from introducing multiple outputs
Date: Tue, 22 May 2018 09:23:30 +0000
Message-ID: <40906.c390923331@nixpkgs.nixlore.dev>
In-Reply-To: <40906@nixpkgs.nixlore.dev>
References: <40906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40906#issuecomment-390923331
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I also felt it was odd to use `${db.out}/include`, instead of `${db.dev}/include`, I guess that the benefit from `[ "out" "lib" ]` compared to `[ "out" "dev" ]` is that runtime dependencies on the `db` shared objects don't include the db binaries in the closure. Honestly I don't know enough about split derivations to judge, and I'd love to know why it's not simply: `[ "lib" "dev" "bin" ]`. (How does `out` and `dev`, compare to the canonical `bin`, `include` and `lib` directories?)
