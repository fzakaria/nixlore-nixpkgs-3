From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: init at 8.0.0
Date: Wed, 10 Apr 2019 12:39:26 +0000
Message-ID: <58512.rc273935989@nixpkgs.nixlore.dev>
In-Reply-To: <58512.rc272299756@nixpkgs.nixlore.dev>
References: <58512@nixpkgs.nixlore.dev> <58512.rc272299756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58512#discussion_r273935989
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5620,6 +5620,7 @@ in
>    };
>  
>    solr = callPackage ../servers/search/solr { };

Hey, I pinged you on IRC the other day, but I think I missed you. I changed my mind about a few things: 1. We usally default the _package_ to the newest version and 2. we should probably add a release note because of the stateVersion magic.

So, essentially I suggest this:
https://github.com/srhb/nixpkgs/commit/73fdcd4b147d441e01a9ce6042490839fc28b35b

If you agree, would you mind rolling that into this commit, and perhaps expand the commit message a bit to actually mention the service change?

Sorry that I was slow to reach out :)
