From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add jo
Date: Mon, 14 Mar 2016 02:30:09 +0000
Message-ID: <13834.c196111579@nixpkgs.nixlore.dev>
In-Reply-To: <13834@nixpkgs.nixlore.dev>
References: <13834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13834#issuecomment-196111579
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm @hrdinka Actually, `upstream-walker` can update usual-style `fetchurl` expressions fine (and I also use it for that), it just doesn't generate them.

The version that put updater metadata in Nix caused _more_ complaints…

And note that `update-walker` only pretends to be declarative — it is declarative for simple things, but imperative for more complex things (see `atop` package, for example, or `sleuthkit`); so putting it into Nix attributes would reduce the expressiveness.
