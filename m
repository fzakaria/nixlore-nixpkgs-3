From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator can't locate Qt libraries
Date: Wed, 08 Mar 2017 20:17:41 +0000
Message-ID: <23562.c285156268@nixpkgs.nixlore.dev>
In-Reply-To: <23562@nixpkgs.nixlore.dev>
References: <23562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23562#issuecomment-285156268
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some developers think that it would lead to a lot of bug reports if development packages "found each other" by simply being installed in a profile. I agree to some extent, but I also think it would useful to have as an option. What would happen if you installed qtcreator and 3 different Qt versions? So the general idea is that if you want a development environment, you use nix-shell and/or write a Nix expression.

But if you want to try the dark side, you can probably set some environment variables to make packages installed in your profile "find each other". That basically makes your whole system a single big development environment.

I believe ```nix-shell -p qtcreator -p qt5.full``` is a (or should be -- it appears broken) supported way to obtain a development environment. Perhaps others have more ideas.
