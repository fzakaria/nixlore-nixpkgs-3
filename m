From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: expose man pages of temporarily installed (nix-shell) packages
Date: Tue, 17 Jan 2017 11:48:44 +0000
Message-ID: <21946.c273118545@nixpkgs.nixlore.dev>
In-Reply-To: <21946@nixpkgs.nixlore.dev>
References: <21946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21946#issuecomment-273118545
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, this does work for me, at least in the case of rofi (on 16.09 and master).  Even in a pure shell
```
$ nix-shell --pure -Q -p rofi -p man -p less
$ man rofi
```
(except for the problem that I need to specify `less` explicitly)
