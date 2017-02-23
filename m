From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygments: 2.1.3 -> 2.2.0
Date: Thu, 23 Feb 2017 16:39:45 +0000
Message-ID: <22863.c282046956@nixpkgs.nixlore.dev>
In-Reply-To: <22863@nixpkgs.nixlore.dev>
References: <22863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22863#issuecomment-282046956
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a Hydra run on this, and this breaks at least `pelican` and `searx`. 

- Pelican is not that important; because it is typically used as an application it is straightforward to use an older version of `pygments` for it.
- `searx` seems to pin exact versions (sigh). @fpletz , is `searx` used as a Python library, or not? If not, then we can keep the current version of `pygments` for `searx`.

If we solve these two issues then I think we can use the latest version of `pygments`. 

The latest version of `pygments` adds some new features (and one [nice fix](https://bitbucket.org/birkenfeld/pygments-main/pull-requests/690/delay-loading-pkg_resources-until-it-is/diff). I'm not sure whether its worth merging for 17.30. What do you think @romildo ?
