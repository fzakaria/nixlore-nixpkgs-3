From: "inigomartinez" <inigomartinez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion 2.9 breaks packages installing custom completions
Date: Thu, 07 Nov 2019 08:47:30 +0000
Message-ID: <71662.c550982029@nixpkgs.nixlore.dev>
In-Reply-To: <71662@nixpkgs.nixlore.dev>
References: <71662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71662#issuecomment-550982029
X-GitHub-Login: inigomartinez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry to say that this MR doesn't fully fix the issue regarding `pkg-config` files. Previous and new versions generate a `pkg-config` file with absolute paths on it and this doesn't allow the use of the `define-variable` option present in `pkg-config` program.

To be able to do this, `datadir` and `sysconfdir` variables must be present in the `.pc` file, and `compatdir`, `completionsdir` and `helpersdir` be relative to this variables, so earlier variables can be redefined modifying the final destination of the latter variables. This approach is present in #[344](https://github.com/scop/bash-completion/pull/344).
