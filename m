From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Tue, 02 Dec 2014 07:48:27 +0000
Message-ID: <5200.c65193904@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-65193904
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 `~/.profile` is read only by login shells, not regular (interactive) shells. (Just tested this.) How about using `~/.bashrc`?

For more info about what dotfiles bash executes commands from, see "man bash" and look for the INVOCATION section.
