From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: set zfsSupport false by default
Date: Sat, 28 Oct 2017 12:07:55 +0000
Message-ID: <30192.c340186283@nixpkgs.nixlore.dev>
In-Reply-To: <30192@nixpkgs.nixlore.dev>
References: <30192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30192#issuecomment-340186283
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc the tests succeed after adding to the test the following line (thanks niksnut):

```
virtualisation.pathsInNixDB = [ (pkgs.grub2.override { zfsSupport = true; }) ];
```
