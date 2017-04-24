From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellAliases are not properly escaped (also escapeShellArg does not handle newlines)
Date: Mon, 24 Apr 2017 08:22:22 +0000
Message-ID: <25143.c296572748@nixpkgs.nixlore.dev>
In-Reply-To: <25143@nixpkgs.nixlore.dev>
References: <25143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25143#issuecomment-296572748
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 any particular reason not to make that a shell function rather than a separate script?

But yes, I agree that a different solution would probably be better for this use case. Maybe write a function and have an alias for that (the function can't be called `time` because it's a shell keyword):

```nix
environment.interactiveShellInit = ''
  time_() {
    time -f '%P (%e real, %S kernel, %U user); %Mk resident\n%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts\n%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv;' "$@"
  }
  alias time=time_
'';
```
(not tested)
