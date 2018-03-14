From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update and introduce Godot and godot_headers
Date: Wed, 14 Mar 2018 00:41:41 +0000
Message-ID: <34971.c372866616@nixpkgs.nixlore.dev>
In-Reply-To: <34971@nixpkgs.nixlore.dev>
References: <34971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34971#issuecomment-372866616
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Twey Currently the PR can't be merged, most likely due to 1bc1909e5b89ec8d0e4ecadcbb5c66de0cb4fb5a. You should rebase your changes over this commit, I think :)

Also, ofborg reported a failure on aarch64-linux. Unfortunately full logs have since been deleted (they're deleted 7 days after build completion), so there's no easy way to know what exactly went wrong.

So, as I guess upstream godot has no support of aarch64 (from https://godot.readthedocs.io/en/latest/development/compiling/introduction_to_the_buildsystem.html#bits), so after having checked godot 2.1.4 didn't build on aarch64 either you could just change the `meta.platforms` value to reflect the “no aarch64” requirement.
