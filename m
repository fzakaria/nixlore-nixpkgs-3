From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run nixpkgs-lint in travis
Date: Wed, 03 Aug 2016 18:38:27 +0000
Message-ID: <17458.c237329779@nixpkgs.nixlore.dev>
In-Reply-To: <17458@nixpkgs.nixlore.dev>
References: <17458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17458#issuecomment-237329779
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple solution is to check only the files modified. The list of files modified can be found with `git diff --numstat HEAD~1`. This means [nixpkgs-lint](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/nixpkgs-lint.pl) needs to accept an argument for a file to only check that file instead of checking all of Nixpkgs.

Also, this might be a duplicate of #11265.
