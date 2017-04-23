From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellAliases are not properly escaped (also escapeShellArg does not handle newlines)
Date: Sun, 23 Apr 2017 10:32:51 +0000
Message-ID: <25143.c296433843@nixpkgs.nixlore.dev>
In-Reply-To: <25143@nixpkgs.nixlore.dev>
References: <25143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25143#issuecomment-296433843
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did this:

```
time = let ls = lib.concatStringsSep "\n" [
    "%P (%e real, %S kernel, %U user); Mk resident" 
    "%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts"
    "%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv"
]; in "/run/current-system/sw/bin/time -f${lib.escapeShellArg ls}";
```

got 

```
alias time='/run/current-system/sw/bin/time -f'%P (%e real, %S kernel, %U user); Mk resident
%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts
%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv''
```

in both bashrc and fish.conf, which is the same problem as in the original report. Am I using it wrong?
