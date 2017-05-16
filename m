From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: restart doesn't work
Date: Tue, 16 May 2017 20:28:44 +0000
Message-ID: <25832.c301905664@nixpkgs.nixlore.dev>
In-Reply-To: <25832@nixpkgs.nixlore.dev>
References: <25832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25832#issuecomment-301905664
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qutebrowser upstream here - what `:restart` does is essentially qutebrowser trying to restart itself by [finding out how it's been launched](https://github.com/qutebrowser/qutebrowser/blob/v0.10.1/qutebrowser/app.py#L514-L541) and then relaunching itself that way and quitting.

That might interfer with how NixOS isolates things from each other, but I really have no idea how NixOS actually works.

Is this something NixOS can solve? Is it something qutebrowser should be more intelligent about? Should it just run `nix-shell -p qutebrowser --run qutebrowser` to rerun itself when it finds out it's on NixOS?
