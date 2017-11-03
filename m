From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lightdm does not "remember" user session
Date: Fri, 03 Nov 2017 19:59:24 +0000
Message-ID: <10349.c341810990@nixpkgs.nixlore.dev>
In-Reply-To: <10349@nixpkgs.nixlore.dev>
References: <10349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10349#issuecomment-341810990
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I accidentally triggered the issue of username not being saved, in my specific case it was because of the user's shell not being listed in `/etc/shells` I had:

```
  users.extraUsers.pbogdan = {
     ...
     shell = pkgs.zsh;
  };
```

without `programs.zsh.enable = true;` set (which adds `zsh` to `/etc/shells`), and the accounts service daemon (that lightdm appears to use to query users) would no longer [consider my user "human"](https://cgit.freedesktop.org/accountsservice/tree/src/user-classify.c).
Forcefully disabling the accounts service also seems to work for this case as it makes lightdm fall back to querying `/etc/passwd` with slightly different logic that doesn't include validating the shell to the extent that accounts service does.
