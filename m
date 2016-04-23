From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Sat, 23 Apr 2016 06:52:04 +0000
Message-ID: <14907.c213676122@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-213676122
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first change seems good to me. It's a bit unfortunate for `subsituteAll` that we prefer to use dashes in nix bindings. For example, I now tested passing a dashed attribute to a derivation and it's just not added to the env silently (or invisible to `bash`).
