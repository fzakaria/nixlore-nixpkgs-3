From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 doesn't build in Darwin sandbox
Date: Fri, 29 Mar 2019 21:34:35 +0000
Message-ID: <58557.c478156976@nixpkgs.nixlore.dev>
In-Reply-To: <58557@nixpkgs.nixlore.dev>
References: <58557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58557#issuecomment-478156976
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch When you get a moment, please trigger a Hydra build of this.

I'm curious to see what happens, but my suspicion is that it will fail under sandboxing because `    export TMPDIR=/tmp/.bazel-$UID` is not permitted inside the sandbox.
