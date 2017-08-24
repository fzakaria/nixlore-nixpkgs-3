From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builtins.concatStringsSep give different output when bind to a variable.
Date: Thu, 24 Aug 2017 13:23:06 +0000
Message-ID: <28533.c324633378@nixpkgs.nixlore.dev>
In-Reply-To: <28533@nixpkgs.nixlore.dev>
References: <28533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28533#issuecomment-324633378
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In
```
    export LUA_PATH=${luaPath}
    export LUA_CPATH=${luaCPath}
```
you dropped the quotes around `${...}`. So bash will interpret the semicolons as statement separators.
