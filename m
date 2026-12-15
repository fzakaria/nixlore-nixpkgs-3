From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linktui: init at 2.0.0
Date: Tue, 15 Dec 2026 09:41:06 +0000
Message-ID: <597935.r6348195570@nixpkgs.nixlore.dev>
In-Reply-To: <597935@nixpkgs.nixlore.dev>
References: <597935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597935#pullrequestreview-6348195570
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215094106.NaIdKube80EsjQxlZEwoDsYf45NrAZsqCtfx6Ybiujo@z>

Changes requested.

Please add yourself to maintainer-list.nix in a separate, first commit.
See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions.

> ```nix
>  version = "2.0.0";
> ```

This should probably match upstream tags.

> ```nix
>  version = "2";
> ```

Also, you can then pass the tag to fetchFromGitHub dynamically:

> ```nix
>  src = fetchFromGitHub {
>    owner = "stinmark";
>    repo = "linktui";
>    tag = "v${finalAttrs.version}";
>    hash = "sha256-uLZWuMT8RvXxu7lAVRYZYexRI5mRRzAlB7fPmOaWzYg=";
>  };
> ```
