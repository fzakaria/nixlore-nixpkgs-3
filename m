From: "palmeida" <palmeida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/os-release is an absolute symlink but should be a relative one for e.g. systemd-nspawn
Date: Thu, 22 Feb 2018 11:44:59 +0000
Message-ID: <28833.c367655972@nixpkgs.nixlore.dev>
In-Reply-To: <28833@nixpkgs.nixlore.dev>
References: <28833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28833#issuecomment-367655972
X-GitHub-Login: palmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@florianjacob I completely agree with your analysis. If generality is not useful here (I don't know enough to judge), option 1 is a lot of extra work for nothing. In my Debian system, `/etc/mtab` is the only other relative link in the root of `/etc`, there are others deeper in the hierarchy. I don't know what could make sense in NixOS. Also, maybe the mode of `os-release` could be `0444`, to reinforce the idea that people aren't supposed to edit the file.

If you are willing to make the PR, please do. I am completely new to NixOS, I have never even edited anything in my system, other than `configuration.nix`, so it would take me a while, and it's time I won't have in the near future.
