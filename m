From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Tue, 10 Apr 2018 17:32:14 +0000
Message-ID: <38639.c380184085@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-380184085
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Yes that's true. That wasn't free though, the cost was tons of manual boilerplate for optional deps. The thing that makes this less bad is the `meta.platforms = unix` and `allowBroken = !stdenv.hostPlatform.isLinux` change can be done *ahead* of anyone trying to debug the specific package. We do enough of that one-time speculative work, and the workflow is `NIXPKGS_ALLOW_BROKEN=1 nix-build '<nixpkgs>' -A foo` just like before.
