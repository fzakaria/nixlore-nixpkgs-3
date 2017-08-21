From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hail: Add NixOS module
Date: Mon, 21 Aug 2017 18:33:43 +0000
Message-ID: <28442.c323818718@nixpkgs.nixlore.dev>
In-Reply-To: <28442@nixpkgs.nixlore.dev>
References: <28442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28442#issuecomment-323818718
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we should separate out "this module gets hail running on a NixOS system" from "this hail profile activates a NixOS system, which happens to include hail itself". The latter should be responsible for `systemd-run`, but it may make sense to have some helper function as part of NixOS to manage that.
