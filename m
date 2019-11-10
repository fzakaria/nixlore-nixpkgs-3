From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Sun, 10 Nov 2019 19:19:05 +0000
Message-ID: <73077.c552224681@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552224681
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This signature in libredirect is very suspicious. I think `access` should return `int` not `int*`:

https://github.com/NixOS/nixpkgs/blob/695a3d4254545968fc3015142c5299c0da5ca0a9/pkgs/build-support/libredirect/libredirect.c#L129

(Offtopic: @angordeyev I figured out black screen problem. I forgot to specify RAM for qemu and it was using 128Mb by default)

Update: fixing the type doesn't change anything because compiler produces exactly the same result.
