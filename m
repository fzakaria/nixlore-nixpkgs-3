From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: give melpa and melpa-stable own scope
Date: Tue, 06 Mar 2018 16:04:37 +0000
Message-ID: <36345.c370832068@nixpkgs.nixlore.dev>
In-Reply-To: <36345@nixpkgs.nixlore.dev>
References: <36345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36345#issuecomment-370832068
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a an alternative fix for my use case:

https://github.com/matthewbauer/nixpkgs/commit/6f341ceed8631da52d7953f16549ff4d89680bd0

This would at least get my config working again- but again we run into the multiple versions of the same package issue. The thing I like about the separate scopes is that it doesn't cross melpa and melpa stable so that if you're "smart" at using it, you wouldn't get any conflicts.  Right now you're going to have issues if you ever use an unstable package that depends on another unstable package.
