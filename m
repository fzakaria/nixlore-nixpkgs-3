From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A sensible config.cache in our stdenv to speed up autoconf builds?
Date: Wed, 13 Apr 2016 14:19:31 +0000
Message-ID: <14586.c209470150@nixpkgs.nixlore.dev>
In-Reply-To: <14586@nixpkgs.nixlore.dev>
References: <14586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14586#issuecomment-209470150
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I was thinking of just having a `disableConfigCache` flag in `mkDerivation` that could turn it off if it causes trouble. There's a slight chance for things implicitly and quietly doing the wrong thing, but I don't think there are that many examples of flags we want to override in individual builds.

At the very least, the config.cache generator could have a "whitelist" of checks that we've decided are unconditionally (or extremely likely to be) safe.
