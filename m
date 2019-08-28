From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unmaintained Packages
Date: Wed, 28 Aug 2019 17:14:22 +0000
Message-ID: <67638.c525838166@nixpkgs.nixlore.dev>
In-Reply-To: <67638@nixpkgs.nixlore.dev>
References: <67638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67638#issuecomment-525838166
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that certain packages have a special deriver that automatically adds a maintainer.

I think a clearer way to check what packages have no maintainers is to use `nix eval`
```
nix eval -f . ed.meta.maintainers
[ ]

nix eval -f . gnome-photos.meta.maintainers                                                                                                                               
[ { email = "lucabru@src.gnome.org"; github = "lethalman"; githubId = 480920; name = "Luca Bruno"; } { email = "jtojnar@gmail.com"; github = "jtojnar"; githubId = 705123; name = "Jan Tojnar"; } { email = "torhedinbronner@gmail.com"; github = "hedning"; githubId = 71978; name = "Tor Hedin Brønner"; } { email = "worldofpeace@protonmail.ch"; github = "worldofpeace"; githubId = 28888242; name = "Worldofpeace"; } ]
```

or perhaps using nix directly would be even better.
