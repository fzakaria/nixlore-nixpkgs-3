From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] lorri: init at unstable-2019-10-30 (backport)
Date: Fri, 15 Nov 2019 11:25:25 +0000
Message-ID: <73451.rc346779338@nixpkgs.nixlore.dev>
In-Reply-To: <73451.patch.bbc256d312ab@nixpkgs.nixlore.dev>
References: <73451@nixpkgs.nixlore.dev> <73451.patch.bbc256d312ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73451#discussion_r346779338
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lorri/default.nix b/nixos/tests/lorri/default.nix
> @@ -0,0 +1,26 @@
> +import ../make-test-python.nix {

The VM test doesn't pass, as the python test runner didn't exist in 19.09 yet. However, porting that to the perl code should be straightforward - can you port testScript to perl?
