From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost-dev references bleed into boost binaries via header macros
Date: Mon, 05 Feb 2018 20:44:34 +0000
Message-ID: <34462.c363215480@nixpkgs.nixlore.dev>
In-Reply-To: <34462@nixpkgs.nixlore.dev>
References: <34462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34462#issuecomment-363215480
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by 76b590405a3e, which caused all headers files to have an absolute rather than relative path in `#line`.
