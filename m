From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.services.<foo>.path and buildInput hooks?
Date: Thu, 16 Mar 2017 17:41:40 +0000
Message-ID: <22498.c287136046@nixpkgs.nixlore.dev>
In-Reply-To: <22498@nixpkgs.nixlore.dev>
References: <22498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22498#issuecomment-287136046
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs I'm not too opinionated on the specific mechanism, but requiring `withPackages`-like solutions (which for Python didn't even exist until a few months ago) further forks the behavior between a build (well tested, every time we run builds) and what people actually use, so I'm hesitant. In other words, why should `buildInputs` be special? Why not use `python.withPackages` there too?

Anyway, as I said I don't care about the specifics, but I am wary of using completely separate mechanisms for the two different use cases.
