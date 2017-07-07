From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "i3: add `configFile` to enable cutom configuration locations"
Date: Fri, 07 Jul 2017 08:21:25 +0000
Message-ID: <27046.c313619404@nixpkgs.nixlore.dev>
In-Reply-To: <27046@nixpkgs.nixlore.dev>
References: <27046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27046#issuecomment-313619404
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A work-around is to use a wrapper if somebody wants for convenience:

```
(pkgs.writeScriptBin "i3" ''
   #! ${pkgs.stdenv.shell} -e
   exec  "${i3.doc}/bin/i3" -c ${./config}
'')
```
