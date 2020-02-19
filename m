From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Wed, 19 Feb 2020 11:28:12 +0000
Message-ID: <51258.c588173727@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-588173727
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens I actually found another project today called exactly `netns-exec` (same as mine) but quite a few years old written in C - this https://github.com/pekman/netns-exec. I opted to keep my version written in Rust since it's less code and hopefully somewhat more trustworthy because of Rust but it probably doesn't matter much in the end whichever one uses.

What that other project did have however was `netns-exec-bus` which is a shell script for making the abstract dbus socket into a normal socket which can be used from within a namespace. So I adapted that a bit and now I don't need to run gpg-agent in any special way, can just use the service defs from home-manager which is pretty awesome overall. See here: https://github.com/johnae/nixos-configuration/blob/master/pkgs/netns-dbus-proxy/netns-dbus-proxy.sh and here: https://github.com/johnae/nixos-configuration/blob/bd1fb72978504db13642af10e7aec398b1ebe740/home/fish.nix#L9

(as a reminder - I've had issues with gpg-agent because of pinentry gnome3 which uses dbus... if you're using some other pinentry variant you probably won't have this issue).
