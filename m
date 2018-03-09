From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libav: remove /bin/sh dependencies
Date: Fri, 09 Mar 2018 12:52:44 +0000
Message-ID: <36583.c371804405@nixpkgs.nixlore.dev>
In-Reply-To: <36583@nixpkgs.nixlore.dev>
References: <36583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36583#issuecomment-371804405
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I think the main motivation is specifically static linking... bringing in a binary and all of its dependent libraries is sometimes a pain and sometimes impossible to do right, as @7c6f434c points out.

And to be honest, if it were up to me there'd be no /bin/sh in the sandbox at all (or it would just immediately error out with a "nice" error message). Many years ago I tried to argue that `system(3)` should take `sh` from PATH...
