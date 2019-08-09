From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lookup hunspell dictionaries in XDG_DATA_DIRS
Date: Fri, 09 Aug 2019 14:55:45 +0000
Message-ID: <65349.c519950688@nixpkgs.nixlore.dev>
In-Reply-To: <65349@nixpkgs.nixlore.dev>
References: <65349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65349#issuecomment-519950688
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is this done with other dictionaries, such as aspell? Also, what if I do not want such impurity? I suppose it could be wrapped with `set XDG_DATA_DIRS=`. See e.g. #26622 for `aspell`.

aspell uses NIX_PROFILES, which has a similar effect, but less standardized than XDG_DATA_DIRS. You can always unset XDG_DATA_DIRS if you don't want hunspell to look there (also need to unset DICPATH and DICTIONARY)
