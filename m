From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: setup self-referential symlink
Date: Sat, 05 May 2018 20:43:38 +0000
Message-ID: <39682.c386833511@nixpkgs.nixlore.dev>
In-Reply-To: <39682@nixpkgs.nixlore.dev>
References: <39682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39682#issuecomment-386833511
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, would it be possible to get ```nix-channel``` to just recognize the new NixOS/nixpkgs format? IIRC the main reason it is set up like this was because NixOS & Nixpkgs used to be separate repos. Maybe there is a simple fix?

The main concern is just the hackiness of this. Right now I think you can just add a separate channel for nixpkgs:

```
$ sudo nix-channel --add https://github.com/yegortimoshenko/nixpkgs nixpkgs
$ sudo nix-channel --update
```

(of course then you have two channels that need to updated)
