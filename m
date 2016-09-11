From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5 impurities break some apps, reporting symbol lookup errors
Date: Sun, 11 Sep 2016 17:56:14 +0000
Message-ID: <17448.c246193840@nixpkgs.nixlore.dev>
In-Reply-To: <17448@nixpkgs.nixlore.dev>
References: <17448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17448#issuecomment-246193840
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> various KDE apps in ~/.nix-profile, certainly, including some outdated ones

Unfortunately, you need to remove the outdated ones to stop the impurity. Desktop applications are necessarily impure, otherwise they could not have themes, icons, input methods, etc. The solution to the Qt 5 impurity in this case was to stop polluting the profile with things that shouldn't be shared.
