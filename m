From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add composeExtensions for composing extension functions
Date: Fri, 26 May 2017 16:58:38 +0000
Message-ID: <24716.c304334695@nixpkgs.nixlore.dev>
In-Reply-To: <24716@nixpkgs.nixlore.dev>
References: <24716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24716#issuecomment-304334695
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would be more practical to compose lists of extensions directly.  We already use
```nix
let # ...
    toFix = lib.foldl' (lib.flip lib.extends) (self: {}) someListOfExtensions;
in lib.fix toFix
```
