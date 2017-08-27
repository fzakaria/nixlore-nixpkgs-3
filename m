From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Turn boot.kernelParams into an attribute set
Date: Sun, 27 Aug 2017 21:37:49 +0000
Message-ID: <28593.c325226455@nixpkgs.nixlore.dev>
In-Reply-To: <28593@nixpkgs.nixlore.dev>
References: <28593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28593#issuecomment-325226455
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: You're absolutely right and this might be somewhat of a dead end here. One solution for this would be to also accept lists for the attribute values (and merge multiple definitions accordingly), to provide multiple values but I fear this would make it way too complicated.

Example:

```nix
{ boot.kernelParams.console = [ "ttyS1,9600" "tty0" ]; }
```
