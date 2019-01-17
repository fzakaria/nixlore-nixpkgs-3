From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 21:39:29 +0000
Message-ID: <48637.c455341720@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-455341720
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar quoting one of your reviews here because github likes to hide stuff after a base change.

> https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248508404
> Move the PATH to updateScript and you can use just [ updateScript versionFlag repoName attrPath ] instead of the writeScript, see #50977. Note that creating commits will most likely break when running in parallel.
>
> Could you do this as well, it will save us needing to have a separate update derivation for every package.

You mean put `https://github.com/NixOS/nixpkgs/pull/50977/files#diff-0fd1c1e67047634d24f4d9fade2735d0R700` in `update.nix`? 

And when you say "move the PATH to updateScript" do mean set `PATH` in `update.sh` and use nix to substitute in the paths?
