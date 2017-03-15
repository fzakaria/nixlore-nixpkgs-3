From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build error with hardware.bumblebee.driver = "nouveau";
Date: Wed, 15 Mar 2017 22:06:09 +0000
Message-ID: <23628.c286894693@nixpkgs.nixlore.dev>
In-Reply-To: <23628@nixpkgs.nixlore.dev>
References: <23628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23628#issuecomment-286894693
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can checkout your own nixpkgs tree:

```
$ git clone git://github.com/nixpkgs/nixpkgs
$ cd nixpkgs
$ git remote add channels git://github.com/nixpkgs/nixpkgs-channels
$ git fetch channels
$ git checkout nixos-unstable # or nixos-17.03
$ git cherry-pick f36b72107c57f5a5c7cbd3a8f9cb63f5f0231e76
# nixos-rebuild switch -I nixpkgs=$PWD
```
