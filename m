From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: doc module: add devdoc
Date: Mon, 23 Apr 2018 04:26:11 +0000
Message-ID: <39049.c383450751@nixpkgs.nixlore.dev>
In-Reply-To: <39049@nixpkgs.nixlore.dev>
References: <39049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39049#issuecomment-383450751
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Care has to be taken that not too many dependencies are pulled in (do we need `texinfoInteractive`)?

1) It was there before even before I started.

Indeed, it is kinda questionable whenever we actually want to build two `texinfo`s for every system (for `stdenv` and the interactive one), but we do that for a bunch of other stuff too (e.g. `bash` and `w3m`). Changing this policy is out of scope of this PR.

2) It is optional. If you disable `.info.enable` it won't be pulled in.
3) How are you going to read the info files without it?
