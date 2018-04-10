From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Tue, 10 Apr 2018 19:35:35 +0000
Message-ID: <38639.c380221269@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-380221269
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That wasn't free though, the cost was tons of manual boilerplate for optional deps.

How is changing say,
````
buildInputs = [ ... numactl ];
````

to:

````
buildInputs [ ... ] ++ lib.enableIfAvailable numactl;
````

"tons of less boilerplate" than:

````
buildInputs [ ... ] ++ lib.optional (stdenv.isLinux && !stdenv.isArm) numactl;
````
?

In both cases you had to modify the expression anyway, since there is no a priori way of knowing whether this specific package allows `numactl` to be optional or not (or whether it only allows it to be optional with some additional `--without-numactl` etc. flag). Sure, you save the one-time effort of writing the `(stdenv.isLinux && !stdenv.isArm)` part but now the tradeoff is everyone else who is reading the code won't know whether `numactl` will be included or not without looking at its expression *and* breaking this use-case in discussion.

> The thing that makes this less bad is the `meta.platforms = unix` and `allowBroken = !stdenv.hostPlatform.isLinux` change can be done ahead of anyone trying to debug the specific package.

I don't understand. Who is supposed to be the one doing that change? The person who wanted to test their theory of the package's dependency closure having too strict `platforms.linux`? I somehow doubt most people want to be doing pull requests where the effective change is changing one error message to another.
