From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: enable strictDeps
Date: Mon, 23 Mar 2020 20:16:35 +0000
Message-ID: <82786.c602832050@nixpkgs.nixlore.dev>
In-Reply-To: <82786@nixpkgs.nixlore.dev>
References: <82786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82786#issuecomment-602832050
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo There is some documentation, though not enough, in https://nixos.org/nixpkgs/manual/#chap-cross . Basically, `strictDeps` makes native act like cross always does, rigorously treating the various sorts of dependencies differently (e.g. run-time deps don't go on the PATH at build time, `-L` and `-isystem` flags stay separate, etc., etc).

By not having native be more permissive than cross, we make the cross builds much less likely to bitrot.
