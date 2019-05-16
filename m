From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Thu, 16 May 2019 02:40:31 +0000
Message-ID: <61575.c492894455@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-492894455
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> build systems will get messed up when they see both

@matthewbauer In what situation does that happen though? Most build systems have a flag that controls whether you want static or dynamic exes. If you link with `-static`, it's going to use `.a` files, or fail complaining (or at least that's what I've observed so far).

`pkgsStaticOnly` would still be as you desire, but having the middle thing as well does allow us to build non-cross static executables that need `.so`s on the way there quite effortlessly today.
