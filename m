From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 20 Sep 2017 16:50:23 +0000
Message-ID: <29295.c330913067@nixpkgs.nixlore.dev>
In-Reply-To: <29295@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#issuecomment-330913067
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, if `manageGitoliteRc` is `false` by default, this option becomes redundant. We can just manage the file if `extraGitoliteRc` is specified, and not manage the file if `extraGitoliteRc` is not specified. The only useful application of `manageGitoliteRc` would be to silence the warning and/or to allow to keep the legacy behaviour, by explicitly setting it to `false`.
