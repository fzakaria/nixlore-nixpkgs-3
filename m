From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject3 introspection typelib not found
Date: Tue, 28 Aug 2018 16:29:47 +0000
Message-ID: <45662.c416652746@nixpkgs.nixlore.dev>
In-Reply-To: <45662@nixpkgs.nixlore.dev>
References: <45662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45662#issuecomment-416652746
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Do you know why this works
```
nix-shell -i python3 -p gobjectIntrospection "[ libnotify ]" "python3.withPackages (ps: with ps; [ pygobject3 ])"
```
while this raises error
```
#!nix-shell -i python3 -p "[ gobjectIntrospection libnotify ]" "python3.withPackages (ps: with ps; [ pygobject3 ])"
ValueError: Namespace Gtk not available
```
