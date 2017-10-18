From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Wed, 18 Oct 2017 15:39:12 +0000
Message-ID: <30399.c337633684@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-337633684
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, what happens when you do that with `NIX_PATH=""`? The code in the PR doesn't expect `<nixpkgs>` to be available. When running builds in e.g. `buildEnv`, we currently need to provide some `<nixpkgs>` to allow bootstrapping. As mentioned above, `fetchTarball` is available in `builtins` so we could use that, except that it doesn't cache.
