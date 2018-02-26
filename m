From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium dead on release 17.09?
Date: Mon, 26 Feb 2018 22:03:05 +0000
Message-ID: <35296.c368666833@nixpkgs.nixlore.dev>
In-Reply-To: <35296@nixpkgs.nixlore.dev>
References: <35296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35296#issuecomment-368666833
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we need this patch: https://chromium.googlesource.com/chromium/src/+/b1e3cfd4f9bfe43a1e08c5670b51c8c80d3e6372 - without it dependency between mojo_platform_bindings and mojo_bindings was being cut (I don't know the original reason behind this).

@bendlas Are you still up? Can you try to apply that patch and start a build? I'm burned out for today...
