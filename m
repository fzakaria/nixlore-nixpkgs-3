From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can NixOS be easier to install into baremetal?
Date: Sat, 07 Apr 2018 09:06:54 +0000
Message-ID: <38499.c379454644@nixpkgs.nixlore.dev>
In-Reply-To: <38499@nixpkgs.nixlore.dev>
References: <38499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38499#issuecomment-379454644
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cx405 Strictly speaking, `configuration.nix` is checked against a strict schema. It is possible in principle to create a specialised UI for editing it, just as it is possible to create specialised UIs for editing HTML (or SmallTalk). It is also possible to create an optional UI for creating missing partitions (of course, once you roughly know what you are doing all the UIs for managing partitions become a lot more annoying than just using the underlying tools).

It's another story that different projects at different stages of development have different bottlenecks, and such an UI is probably not solving any of our _current_ bottlenecks. It might still be too risky to use NixOS without knowing Nix (the system won't break on upgrade, but one might be stuck while trying to upgrade and it is way easier to guide users through complicated tricks when the users actually have looked at the three manuals); just a configuration editor will not solve the problem here.
