From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Python library wrappers
Date: Tue, 15 Jan 2019 17:03:43 +0000
Message-ID: <53816.c454469637@nixpkgs.nixlore.dev>
In-Reply-To: <53816@nixpkgs.nixlore.dev>
References: <53816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53816#issuecomment-454469637
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. The point is that it is agnostic to where the file is stored. `exec` has two big advantages
- completely separates the environment, which means we can use variables and do imports without potentially messing with the execution of the model
- is a simple statement, which means it can be injected anywhere (`from __future__ import print_function; print(42)`) without worrying about semicolons vs. newlines, indentation etc.

Why would that be problematic in the binary case? It could still be put in `nix-support` or similar (I don't know if `nix-support` has special propagation semantics).
