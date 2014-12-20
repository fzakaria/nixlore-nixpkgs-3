From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-options: Handle submodules
Date: Sat, 20 Dec 2014 18:58:01 +0000
Message-ID: <5415.c67745849@nixpkgs.nixlore.dev>
In-Reply-To: <5415@nixpkgs.nixlore.dev>
References: <5415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5415#issuecomment-67745849
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last patch is used to produce nicer error messages with the new system, currently the new system only handle nice error messages if there is a typo in the last attribute, but not if there is a typo in one of the attributes before that.

Before:

```
$ nixos-option services.xserve.foo
[…]/nixos-option: eval: line 136: unexpected EOF while looking for matching ``'
[…]/nixos-option: eval: line 137: syntax error: unexpected end of file
An error occurred while looking for attribute names.
error: undefined variable `config' at (string):11:11
```

After:

```
$ nixos-option services.xserve.foo
An error occurred while looking for attribute names.
error: attribute `config.services.xserve.foo' missing
```
