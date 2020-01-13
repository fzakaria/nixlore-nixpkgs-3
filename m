From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Mon, 13 Jan 2020 01:39:04 +0000
Message-ID: <74893.rc365628688@nixpkgs.nixlore.dev>
In-Reply-To: <74893.rc365540807@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev> <74893.rc365540807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#discussion_r365628688
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkInputs = [ autoPatchelfHook ];
> +
> +  # The test executables aren't able to find libmkldnn.so through
> +  # LD_LIBRARY_PATH, so patch them.
> +  doCheck = true;
> +  preCheck = ''
> +    addAutoPatchelfSearchPath $PWD/src
> +    autoPatchelf tests examples

The claim of being a lie was itself a lie, due to an unrelated issue.  This takes a while to rebuild and re-run the tests on my laptop, so by the time it finished with a failure I had forgotten what I was attempting :)

The tests actually pass just fine with a simple `LD_LIBRARY_PATH` env var set, and the installed artifacts look good, so I think what we've got right now in the PR is the optimal fix in terms of both simplicity for test running, clarity of maintenance, and avoiding pollution of the installed artifacts for fixing test issues.
