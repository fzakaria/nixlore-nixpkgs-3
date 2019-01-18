From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgitPrivate - Can't open user config file ...ssh-config: No such file or directory
Date: Fri, 18 Jan 2019 18:27:56 +0000
Message-ID: <54274.c455642452@nixpkgs.nixlore.dev>
In-Reply-To: <54274@nixpkgs.nixlore.dev>
References: <54274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54274#issuecomment-455642452
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may have to turn off the sandbox in this case. I think it will block access to any of the /home directory locations.

```
nix-build -A heimdall1 --option sandbox false
```
