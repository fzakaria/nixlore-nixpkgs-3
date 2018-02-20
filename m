From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 20 Feb 2018 14:55:38 +0000
Message-ID: <20649.c367002915@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-367002915
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Ok the fact that you have not seen the segfault is interesting, are you on linux 64bit? Are you using julia 0.6.2? does it work (non-segafualt) even in a pure nix-shell?
The shortest way to reproduce is:
`nix-shell --pure -p julia --run 'julia -e "error()"'`

could you try?

2. dependencies should be defined in a toml file like [here](https://github.com/JuliaLang/Pkg3.jl/blob/master/Project.toml). Every package has it's own unique id (if it happens that multiple packages have the same name, it's not a problem, and renaming a package does not change much since the uuid stays the same). Also if I understood/remember well, the LOAD_PATH variable is changed, and it's replaced to a data structure containing multiple paths for system-level packages and official julia pkgs, user packages...
Pinning a version should be easier (ie. add JSON @0.10), tarball are now preferred to git clone because of space/speed, and I even think better precompilation

edit: notes: I'm not involved in the dev of Pkg3, I just saw a youtube video weeks ago, so if anybody knows better if it will help the integration with nixpgks it would be useful to know :D
