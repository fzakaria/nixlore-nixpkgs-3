From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Sat, 30 Dec 2017 06:03:47 +0000
Message-ID: <33106.c354529695@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354529695
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i also just ran into this bug, i had a `/lib64` symlink pointing to `lib`, but nixos aint got a `/lib`!, so it failed hard

also, running `chrootenv` as root somehow deleted `/bin/sh`!
