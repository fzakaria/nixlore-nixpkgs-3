From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive-bin: remove detecting of local directory from mktex*
Date: Tue, 31 May 2016 20:56:56 +0000
Message-ID: <15874.c222818019@nixpkgs.nixlore.dev>
In-Reply-To: <15874@nixpkgs.nixlore.dev>
References: <15874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15874#issuecomment-222818019
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed -- unfortunately `argv0` trick doesn't work with scripts (strange that it worked for me when I've tested it -- I might have run a manually-patched version instead). I'm now instead patching `mktex*` scripts to not detect and use their local paths.
