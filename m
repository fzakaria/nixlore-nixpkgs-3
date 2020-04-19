From: "jjwatt" <jjwatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hy: 0.17.0 -> 0.18.0
Date: Sun, 19 Apr 2020 17:33:22 +0000
Message-ID: <84661.rc410952812@nixpkgs.nixlore.dev>
In-Reply-To: <84661.rc408445117@nixpkgs.nixlore.dev>
References: <84661@nixpkgs.nixlore.dev> <84661.rc408445117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84661#discussion_r410952812
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hy/default.nix b/pkgs/development/interpreters/hy/default.nix
> @@ -1,23 +1,33 @@
> [...]
>    ];
>  
> +  checkPhase = ''
> +    PATH=$out/bin:$PATH pytest
> +  '';
> +
> +  # Hy does not include tests in the source distribution from PyPI, so skip testing.
> +  doCheck = false;

Ah yeah. So, since doing this, I've found out that doCheck is *usually* false, but I wanted to show that you could run it manually if you pulled the src/git yourself. And, in fact, it runs and passes with what I put in there. I think I understand what you're suggesting, and I agree that it's better than nothing. Since I can make the tests work, but since the tests aren't included in PyPI, what do you think about switching from fetching from PyPI to fetching from github? I would much rather do that and be able to run the real tests rather than just running the simple executable sanity check. I just wasn't sure if we should always prefer PyPI as a "source" when it's available. The same version *is* available from github with the tests, though. Let me know if you think of that route!
