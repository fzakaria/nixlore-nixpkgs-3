From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel is not supported on darwin
Date: Mon, 21 Nov 2016 21:40:23 +0000
Message-ID: <20579.c262075690@nixpkgs.nixlore.dev>
In-Reply-To: <20579@nixpkgs.nixlore.dev>
References: <20579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20579#issuecomment-262075690
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I wrote this implementation. I tried a number of other strategies in addition to buildFHSUserEnv, which really isn't meant to be used at build-time like this, but it's very finicky. The build process for this package results in the various compiler binaries having hardcoded paths that are used, not for themselves, but for programs they build. So the dependencies in that category need to be in the same locations at build-time and run-time.

I don't have access to a Darwin machine right now, but would be happy to advise.
