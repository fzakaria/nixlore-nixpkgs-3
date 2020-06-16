From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Tue, 16 Jun 2020 21:25:18 +0000
Message-ID: <85023.rc441151204@nixpkgs.nixlore.dev>
In-Reply-To: <85023.patch.a71acfeb0bab@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev> <85023.patch.a71acfeb0bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#discussion_r441151204
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debts/default.nix b/pkgs/development/python-modules/debts/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "0.5";
> +
> +  # pypi does not ship tests
> +  src = fetchFromGitLab {
> +    domain = "framagit.org";
> +    owner = "almet";
> +    repo = "debts";
> +    rev = "09ee167c"; # no tags

That's a shame. In that case we should at the very least use a fully-qualified rev instead of a shortened one.

But I kind of think "no tags (-> no automatic updates)" outweighs "no tests", so I'd rather fetch it from pypi for now. Maybe create an issue against the upstream repo, notifying them that tags would be useful :)
