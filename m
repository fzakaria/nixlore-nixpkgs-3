From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: Limit usage of --extra-framework-dirs on Darwin for compat
Date: Tue, 19 Jun 2018 20:00:02 +0000
Message-ID: <41084.c398525962@nixpkgs.nixlore.dev>
In-Reply-To: <41084@nixpkgs.nixlore.dev>
References: <41084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41084#issuecomment-398525962
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the flags where added for linux->darwin and this fixes native darwin

Again, the problem probably is that I do not understand the original issue. How stopping to include frameworks in certain cases can help with a cross-compilation to Darwin, when Darwin is _exactly_ where these frameworks are needed?

I see how this could fix Darwin -> Linux compilation if `buildHost` libraries were included and the linker tried then to link a Linux binary to Darwin frameworks.
I now see that those frameworks are needed for host only, so, then, I think the condition should be `hostPlatform.isDarwin`, because we want to link with macOS frameworks when we are building a binary for it, regardless of the build platform (and of the target platform, I think).
