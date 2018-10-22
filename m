From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Uninformative error "operation is only supported by LocalStore" after 17.09->18.09 upgrade
Date: Mon, 22 Oct 2018 00:58:25 +0000
Message-ID: <48470.c431719519@nixpkgs.nixlore.dev>
In-Reply-To: <48470@nixpkgs.nixlore.dev>
References: <48470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48470#issuecomment-431719519
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another strange symptom: if I try to remove a package (`nix-env -e homePkgs`, where `homePkgs` is defined in my `~/.nixpkgs/config.nix`), then thousands of `nix-daemon` processes get created and my system begins to slow down, until I press ctrl-C to stop `nix-env`.

The nix-daemon output (not sure if stdout or stderr) includes lots of lines like `accepted connection from pid 9438, user root`.
