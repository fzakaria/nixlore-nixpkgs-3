From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make gcc5 a nativeBuildInput for OpenCV.
Date: Fri, 28 Jul 2017 14:59:10 +0000
Message-ID: <27694.c318675282@nixpkgs.nixlore.dev>
In-Reply-To: <27694@nixpkgs.nixlore.dev>
References: <27694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27694#issuecomment-318675282
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get that, but surely the native/cross distinction comes up much more
rarely (only cross compiling) than build time/runtime (any build,
especially important with nixops where closure size matters).

I think the naming contributes to people putting things in buildInputs
unnecessarily, as in this case. If buildInputs was called
runTimeDependencies people would think twice about putting gcc in there.

On Jul 28, 2017 16:49, "Joachim F." <notifications@github.com> wrote:

> @chpatrick <https://github.com/chpatrick> the runtime/buildtime
> distinction has to do with where the code is supposed to be executed. If it
> is build-time only it must be compatible with the build machine; if it is
> run-time it must be compatible with the host machine (using gnu
> terminology). If build=host, then buildInputs=nativeBuildInputs.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/27694#issuecomment-318672462>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAy0z3Co8_LKK-eFZhnyp65QVWWT6LxNks5sSfUMgaJpZM4OlrPg>
> .
>
