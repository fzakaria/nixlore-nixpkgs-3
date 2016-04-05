From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos 16.03 gitlab won't start
Date: Tue, 05 Apr 2016 20:39:53 +0000
Message-ID: <14478.c205980465@nixpkgs.nixlore.dev>
In-Reply-To: <14478@nixpkgs.nixlore.dev>
References: <14478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14478#issuecomment-205980465
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something else that doesn't make sense to me, this is a fresh install I rm -rf /var/lib/containers/gitlab

However when I logged in via nixos-container root-login

[root@gitlab:~]# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"15.09.911.53286a8"

Why is it not 16.03 like the core os? is my system somehow tainted?  I was running 15.09 and just upgraded to 16.03.  When I run it locally I get what I would expect

[root@toadman:~]# nixos-version
16.03.503.3f96280 (Emu)
[root@toadman:~]# nix-env --version
nix-env (Nix) 1.11.2
[root@toadman:~]# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.03.503.3f96280"
