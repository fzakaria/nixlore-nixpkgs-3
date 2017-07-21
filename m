From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase-5.9.0 build failing on Darwin
Date: Fri, 21 Jul 2017 08:48:59 +0000
Message-ID: <27474.c316943922@nixpkgs.nixlore.dev>
In-Reply-To: <27474@nixpkgs.nixlore.dev>
References: <27474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27474#issuecomment-316943922
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukeadams you are welcome to push the sed-lines to a great patch file. Be aware that the lines above constitute only a small part of what is needed to make a great mkspec for mac that works with any qtsubmodule under `/nix/store`. There following are missing parts i noticed the last time i had a chance to work on these:
- qtwebegine fails to build darwin
- qtwebkit fails to build on darwin

The main reason is that the mkspec misses the correct paths to the OpenGL.framework under nix store.
