From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PATH not set in mksh (or sh) over non-interactive SSH connection
Date: Sun, 23 Apr 2017 09:20:13 +0000
Message-ID: <25100.c296430224@nixpkgs.nixlore.dev>
In-Reply-To: <25100@nixpkgs.nixlore.dev>
References: <25100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25100#issuecomment-296430224
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While bash will source `/etc/bashrc` and zsh will source `/etc/zshenv` in non-interactive shells, there is no equivalent in `mksh`. You will need to invent your own wrapper command around `mksh` to source `/etc/profile` or make mksh a login shell.
