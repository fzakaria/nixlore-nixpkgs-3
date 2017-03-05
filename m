From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sublime Text tries to use /bin/bash when executing commands for build systems
Date: Sun, 05 Mar 2017 21:45:21 +0000
Message-ID: <12011.c284265493@nixpkgs.nixlore.dev>
In-Reply-To: <12011@nixpkgs.nixlore.dev>
References: <12011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12011#issuecomment-284265493
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like it's trying to link to the wrong libc somehow.
I would suggest using a direct path to a bash from the nix store (${bash}/bin/bash I suppose) in case it tries to exec it directly. I'm not sure how to debug the new error, `strace` might sound like a good idea.
