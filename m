From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make mpv mpris plugin install script not as $out
Date: Wed, 17 Jul 2019 15:28:13 +0000
Message-ID: <64976.c512330571@nixpkgs.nixlore.dev>
In-Reply-To: <64976@nixpkgs.nixlore.dev>
References: <64976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64976#issuecomment-512330571
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what I'm seeing is this is an mpv [C plugin](https://mpv.io/manual/master/#c-plugins) and it default loads them from [`.config/mpv/scripts`](https://mpv.io/manual/master/#files-~/-config/mpv/scripts/).

But linking the way you've suggested here is impractical, apparently you can load a plugin if you just pass
`--script $path_to_so` on the command line. Can we use that feature somehow within nix?
I also wonder if you can pass multiple `--script` for multiple plugins or if it can be a directory.
