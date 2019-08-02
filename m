From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picard broken at run-time: Could not find the Qt platform plugin "xcb" in ""
Date: Fri, 02 Aug 2019 10:45:13 +0000
Message-ID: <65776.c517655478@nixpkgs.nixlore.dev>
In-Reply-To: <65776@nixpkgs.nixlore.dev>
References: <65776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65776#issuecomment-517655478
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to fix this you'd need to use `wrapQtApp` manually since `wrapQtAppsHook` ignores non elf files.
(see latest qt docs)

And it can still have issues like in`qutebrowser`( #65290) because `pyqt` is out of date.

###### note the duplicate issues for qutebrowser...
