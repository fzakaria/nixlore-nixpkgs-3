From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A per-user configuration.nix
Date: Sun, 13 Nov 2016 19:12:59 +0000
Message-ID: <3990.c260205524@nixpkgs.nixlore.dev>
In-Reply-To: <3990@nixpkgs.nixlore.dev>
References: <3990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3990#issuecomment-260205524
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexeymuranov: hmm, one can always do such things, though it may not be pretty:

``` bash
source bashrc-common
if [ grep -q '^ID=nixos' /etc/os-release ]; then
    source bashrc-nixos
    # ^ containing e.g. source ~/nix-profile/share/git/contrib/completion/git-prompt.sh
else...
```
