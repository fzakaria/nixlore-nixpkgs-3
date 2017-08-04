From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gogs: Wrapper causes symlinks to be created all over the place
Date: Fri, 04 Aug 2017 10:27:01 +0000
Message-ID: <27866.c320215133@nixpkgs.nixlore.dev>
In-Reply-To: <27866@nixpkgs.nixlore.dev>
References: <27866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27866#issuecomment-320215133
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is now the environment variable `STATIC_ROOT_PATH` mentioned in the [configuration cheat sheet](https://gogs.io/docs/advanced/configuration_cheat_sheet). 
> Upper level of template and static files path, default is the path where Gogs is located.

Maybe the behaviour has changed that `gogs` is looking for those directories `public` and `templates` "where gogs is located" instead of the current working directory. That could save us from those pesky symlinks.
