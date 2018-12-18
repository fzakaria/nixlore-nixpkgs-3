From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luigi: enable local modules discovery
Date: Tue, 18 Dec 2018 13:15:53 +0000
Message-ID: <51901.rc242531516@nixpkgs.nixlore.dev>
In-Reply-To: <51901.patch.a84a457f62a8@nixpkgs.nixlore.dev>
References: <51901@nixpkgs.nixlore.dev> <51901.patch.a84a457f62a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51901#discussion_r242531516
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/luigi/default.nix b/pkgs/applications/networking/cluster/luigi/default.nix
> @@ -19,6 +19,9 @@ python3Packages.buildPythonApplication rec {
>    # Requires tox, hadoop, and google cloud
>    doCheck = false;
>  
> +  # This enables accessing modules stored in cwd
> +  makeWrapperArgs = ["--prefix PYTHONPATH . :"];

At first glance this approach seems a little impure.  If you're testing user-provided python modules in dev shouldn't you set PYTHONPATH on your own to your own modules, rather than have all invocations of `luigi` add `.`, wherever that may be?  Once you have your module ready to go to production, it seems like the best way might be to package it properly and add it as a dependency of luigi (perhaps via an extra plugins attribute), as we do for things like git plugins?
