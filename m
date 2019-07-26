From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Fri, 26 Jul 2019 09:30:59 +0000
Message-ID: <65399.c515379765@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-515379765
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: Can you please clarify this. In the manual you linked to the example expression starts with

```
{ mkDerivation, lib, qtbase }:
```

and the text says

```Import mkDerivation and Qt (such as qtbase modules directly. Do not import Qt package sets; [...]```.

This confuse me, since in [this comment](https://github.com/NixOS/nixpkgs/pull/65366#discussion_r307402401) you seem to say the correct fix is to use ```qt5.mkDerivation``` (which AFAICT uses the qt5 package set). So, is using ```{ fetchurl, qt5 }: qt5.mkDerivation { ... }``` ok?

> Packages that conformed to the prior version of the manual should not need to be updated.

This also confuse me:

* Where is the prior version of the manual?
* If the manual changed (new recommended way to write expressions for Qt apps), why shouldn't every expression be updated to follow the latest guideline?
