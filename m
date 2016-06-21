From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Make escapeShellArg more robust
Date: Tue, 21 Jun 2016 03:18:38 +0000
Message-ID: <16377.c227330272@nixpkgs.nixlore.dev>
In-Reply-To: <16377@nixpkgs.nixlore.dev>
References: <16377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16377#issuecomment-227330272
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also if we want to make the string single-quoted only if it is needed we could still add `escapeShellArgPretty` or something like that, which then first checks for dangerous characters and only then runs `escapeShellArg`. But that would decrease performance for something that would have little gain because it's usually only visible with `set -x` or by looking at the builder script directly.
