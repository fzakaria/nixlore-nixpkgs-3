From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift service doesn't quite work
Date: Sat, 31 Mar 2018 13:26:21 +0000
Message-ID: <38216.c377692910@nixpkgs.nixlore.dev>
In-Reply-To: <38216@nixpkgs.nixlore.dev>
References: <38216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38216#issuecomment-377692910
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The situation with user services and Nix is far from polished: see this issue https://github.com/NixOS/nixpkgs/issues/17858. I haven't been following for a while so this could be outdated (but should work); in short you have to run 

```
$ systemctl --user start redshift
````
to start the service once, and if you want to enable it

```
$ mkdir -p ~/.config/systemd/user/default.target.wants
$ touch ~/.config/systemd/user/default.target.wants/redshift.service 
```
