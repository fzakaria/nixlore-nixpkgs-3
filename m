From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emscripten
Date: Mon, 23 May 2016 18:52:06 +0000
Message-ID: <15636.c221061199@nixpkgs.nixlore.dev>
In-Reply-To: <15636@nixpkgs.nixlore.dev>
References: <15636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15636#issuecomment-221061199
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking in emcc it looks like it "fakes" it for the conftest because you can't natively run javascript output. You need to trick configure into thinking EMCC is a real compiler. Try setting the "CONFIGURE_CC" to `which gcc`. If that fixes it we can mod the default.nix to set it by default.

If none of that works you can just remove those lines that check for cross compiling and the rest should be able to configure but YMMV.

https://github.com/kripken/emscripten/blame/07b87426f898d6e9c677db291d9088c839197291/emcc.py#L187
