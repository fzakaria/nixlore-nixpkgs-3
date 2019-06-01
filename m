From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: disable fdatasync when building the XDG MIME database
Date: Sat, 01 Jun 2019 02:42:55 +0000
Message-ID: <62076.c497905975@nixpkgs.nixlore.dev>
In-Reply-To: <62076@nixpkgs.nixlore.dev>
References: <62076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62076#issuecomment-497905975
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A note, for posterity: one possible alternative would be to `export ac_cv_func_fdatasync=no` during the configure phase of shared-mime-info.  This disables syncing for all invocations of `update-mime-database`, not only the ones that have the environment variable explicitly passed to them.  This is the solution Gentoo took.  It would cause quite a few rebuilds here.
