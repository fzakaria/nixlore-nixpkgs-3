From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: Could not set up terminal
Date: Fri, 14 Sep 2018 20:35:26 +0000
Message-ID: <36146.c421477116@nixpkgs.nixlore.dev>
In-Reply-To: <36146@nixpkgs.nixlore.dev>
References: <36146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36146#issuecomment-421477116
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting TERMINFO_DIRS, that's the way we use to fix it. But fish being very interactive by nature, it initializes the terminal before reading event the most elementary config files. Usually, the shell is responsible for initializing the env vars, so we have a chicken and egg problem here. We need fish to parse and export TERMINFO_DIRS, but fish needs TERMINFO_DIRS to be configured before starting. All the shells handle this by delaying term setup until env vars are read. Fish did it for some time then this problem appeared. Bisection could find the culprit.

If we cannot / do not want to fix this upstream in fish, we can also 
1) add rxvt_unicode to ncurses. It must be the only term emulator that is not in upstream ncurses database. there is no reason to keep it lonely and isolated like that ;-)
2) We could wrap/patch fish in nixos to first parse the environment. The following would be enough. But do we want to wrap every fish invocation in sh ?

```bash
#!/nix/store/...-sh/bin/sh
exec /nix/store/...-fish/bin/fish "$@"
```
