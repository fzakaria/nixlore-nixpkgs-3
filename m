From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Fri, 02 Dec 2016 12:10:37 +0000
Message-ID: <20844.c264440891@nixpkgs.nixlore.dev>
In-Reply-To: <20844@nixpkgs.nixlore.dev>
References: <20844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844#issuecomment-264440891
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh :-1: on nix-shell shebang. and i tried to use them initially but i quickly needed more then what nix-shell shebang offered.

How so? If I understand the `update.nix` correctly, all `passthru.updateScript` (or `meta.updateScript` but won't that cause a rebuild?) needs to be is a script that knows where the file that `src = ...` uses is.

Regarding the snippets, we could attach the `updateFromGitHub` to `fetchFromGitHub.update` and so have something like `passthru.updateScript = src.update;`. This we could do with most fetchers I suppose. By default they would write to `src.json` or `src.nix`.
```
mkDerivation {
  src = fetchFromGitHub { }; # The arguments are in `src.nix`. `fetchFromGitHub` has `src ? src.nix`. Or do we still have issues with finding the path?
  passthru.updateScript = src.update; 
};
```
