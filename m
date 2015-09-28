From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: qtcreator: fix examples (make them visible)
Date: Mon, 28 Sep 2015 10:40:15 +0000
Message-ID: <9817.c143704626@nixpkgs.nixlore.dev>
In-Reply-To: <9817@nixpkgs.nixlore.dev>
References: <9817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9817#issuecomment-143704626
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor 
Looks like we need for every submodule do also «make install_docs».
«make install» already should install examples, but looks like there is something wrong with paths. By default make is trying to install examples to the directory where Qt is installed (I guess, it's determined by «qmake -query» output).
