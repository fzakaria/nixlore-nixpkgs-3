From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchcargo is non-deterministic
Date: Wed, 24 Aug 2016 16:37:28 +0000
Message-ID: <14125.c242129868@nixpkgs.nixlore.dev>
In-Reply-To: <14125@nixpkgs.nixlore.dev>
References: <14125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14125#issuecomment-242129868
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly we don't have a mechanism to override `depsSha256` (it needs to be supported). However, you can rebuild your whole NixOS from a modified repository:

```
$ nixos-rebuild switch -I nixpkgs=/absolute/path/to/patched/nixpkgs
```
