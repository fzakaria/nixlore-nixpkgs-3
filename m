From: "anicole" <anicole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KeePass: add plugin support; include keefox
Date: Wed, 02 Dec 2015 21:47:20 +0000
Message-ID: <11206.c161443888@nixpkgs.nixlore.dev>
In-Reply-To: <11206@nixpkgs.nixlore.dev>
References: <11206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11206#issuecomment-161443888
X-GitHub-Login: anicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas I've merged changes into keepass'es default.nix and moved patch into two fragment files. Also, I've updated keefox .xpi version to `1.5.4b2`.

`unsafeDiscardStringContext` helped me silence errors (`the string... is not allowed to refer to a store path`). If you have a moment, could you please point me to an explanation for what this error really means and especially why `unsafeDiscardStringContext` _has not_ been needed with the patch inlined? Is it some technical detail of handling string concatenation with `+` vs only replace/concat, or is this derivation really unsafe?

Full stack:

```
error: while evaluating the attribute ‘pluginLoadPathsPatch’ of the derivation ‘keepass-2.30’ at /git/nixpkgs/pkgs/build-support/build-dotnet-package/default.nix:17:7:
while evaluating anonymous function at /git/nixpkgs/pkgs/applications/misc/keepass/default.nix:31:16, called from undefined position:
the string ‘/nix/store/1qcj4pmraqp9zcdk9zhyf77v7x53gx5p-keefox-1.5.4b2’ is not allowed to refer to a store path (such as ‘!out!/nix/store/dcinbgf7dvkhccm88ddm0vnrma4gxrb3-keefox-1.5.4b2.drv’), at /git/nixpkgs/pkgs/applications/misc/keepass/default.nix:31:19
```
