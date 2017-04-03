From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pharo broken on 17.03
Date: Mon, 03 Apr 2017 13:42:15 +0000
Message-ID: <24541.c291146242@nixpkgs.nixlore.dev>
In-Reply-To: <24541@nixpkgs.nixlore.dev>
References: <24541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24541#issuecomment-291146242
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `git bisect` has completed: [git-bisect-log.txt](https://gist.github.com/lukego/2d43d3a1b2e273f03849cae19cb90f4a). The trouble is that many versions were "Skipped" because they couldn't be built e.g. because the source URL referenced in the older nixpkgs version is not valid. (Would be nice if Hydra would cache sources for 5+ years and/or migrate them onto ipfs... has this been discussed?)

Overall the theme of the suspicious commits seems to be "hardening." I will check if there is some obvious solution based on the content of those commits. Otherwise perhaps have to find a way to make them build somehow e.g. yuckery with applying patches to make the sources findable.
