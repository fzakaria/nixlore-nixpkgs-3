From: "jdx" <jdx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 3.43.16 -> 7.5.7
Date: Mon, 17 Sep 2018 09:01:01 +0000
Message-ID: <42869.c421935008@nixpkgs.nixlore.dev>
In-Reply-To: <42869@nixpkgs.nixlore.dev>
References: <42869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42869#issuecomment-421935008
X-GitHub-Login: jdx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stumbled across this (I'm the maintainer of the Heroku CLI). I don't know much about nixos, but you guys might be able to do something like we do for our [homebrew formula](https://github.com/heroku/homebrew-brew/blob/master/Formula/heroku.rb#L4).

That tarball is all the node js files needed to run heroku. If you either put a `node` bin on the `PATH` or map the shebang to node >=8 like we do in the formula that would be much easier I think. No need to mess with yarn.
