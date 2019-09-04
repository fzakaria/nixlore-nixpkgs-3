From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Wed, 04 Sep 2019 14:24:59 +0000
Message-ID: <65397.c527924648@nixpkgs.nixlore.dev>
In-Reply-To: <65397@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#issuecomment-527924648
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
* added `githubId`
* replace nested `types.either` with `types.oneOf`
* revert `passwordFile` to `types.path`
* use tmpfiles for creating `dataDir`
* use tmpfiles for static web content (database password is still handled in `preStart`)
* for `settingsFile`, make tmpfiles do copies instead of symlinks since Sympa doesn't seem to handle symlinks well
