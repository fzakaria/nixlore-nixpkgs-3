From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] beets: use new essentia package for absubmit plugin
Date: Fri, 04 Oct 2019 12:47:27 +0000
Message-ID: <70392.rc331482538@nixpkgs.nixlore.dev>
In-Reply-To: <70392.patch.c7da4dc81b13@nixpkgs.nixlore.dev>
References: <70392@nixpkgs.nixlore.dev> <70392.patch.c7da4dc81b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70392#discussion_r331482538
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -164,6 +169,11 @@ in pythonPackages.buildPythonApplication rec {
>      nose
>      rarfile
>      responses
> +    # The following are plugin's deps but there are tests for them so we add them
> +    # to our input no matter what the user may override in his overlays.

Nitpick:

```suggestion
    # to our input no matter what users may override in their overlays.
```

Nevertheless, if the feature is explicitly disabled by the user, why even run the tests?
