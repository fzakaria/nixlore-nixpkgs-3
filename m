From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Fri, 02 Dec 2016 12:45:02 +0000
Message-ID: <20844.c264446468@nixpkgs.nixlore.dev>
In-Reply-To: <20844@nixpkgs.nixlore.dev>
References: <20844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844#issuecomment-264446468
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Regarding the snippets, we could attach the `updateFromGitHub` to `fetchFromGitHub.update` and so have something like `passthru.updateScript = src.update;`. This we could do with most fetchers I suppose. By default they would write to `src.json` or `src.nix`.
>```
>mkDerivation {
>  src = fetchFromGitHub { }; # The arguments are in `src.nix`. `fetchFromGitHub` has `src ? src.nix`. Or do we still have issues with finding the path?
>  passthru.updateScript = src.update; 
>};
>```

It is easy to update sha256 in-place (it is unique and it has no
interesting structure inside, after all), and I think source URLs should
refer to `version`, together with the name. Most of the packages contain
just one `version = ` line. I remember that having `src.nix` got people
annoyed last when I tried it, and updating the version in-place seems to
work just fine in my current experience with auto-updaters.
