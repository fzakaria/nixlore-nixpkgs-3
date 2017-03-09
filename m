From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator can't locate Qt libraries
Date: Thu, 09 Mar 2017 07:17:17 +0000
Message-ID: <23562.c285274157@nixpkgs.nixlore.dev>
In-Reply-To: <23562@nixpkgs.nixlore.dev>
References: <23562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23562#issuecomment-285274157
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> then the qtcreator package should have an option to specify the version of Qt that it relies on

It has such an option for specifying the Qt version that qtcreator itself builds with. However, it makes a lot of sense to keep that separate from the Qt version used by the projects worked on within qtcreator. This also wouldn't cover the case of non-qt libraries being used from within qtcreator.

One alternative option you may want to consider, which is the usual approach on NixOS for programs which need data from other packages at runtime and don't have the paths baked into them but go through a search path specified in an environment variable, is to make a wrapper for qtcreator that sets the appropriate environment variables (like nix-shell does) and install that.
