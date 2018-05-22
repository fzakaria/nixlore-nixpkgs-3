From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.udiskie: replace alias with abort
Date: Tue, 22 May 2018 22:37:56 +0000
Message-ID: <40942.c391162731@nixpkgs.nixlore.dev>
In-Reply-To: <40942@nixpkgs.nixlore.dev>
References: <40942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40942#issuecomment-391162731
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in d4890642b40b297f654c4cf9adfad742aa507a99 because this breaks `nix-env -qa`:
```
$ nix-env -f . -qa
error: evaluation aborted with the following error message: 'pythonPackages.udiskie has been replaced by udiskie'
(use '--show-trace' to show detailed location information)
```
