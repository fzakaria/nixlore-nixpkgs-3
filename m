From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Fri, 04 Sep 2015 12:13:58 +0000
Message-ID: <9656.c137719381@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-137719381
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, it makes perfect sense for `slock` to try and protect itself against OOM. I use `slock` to lock my machine at work, and that machine performs expensive computations while I'm away (but logged in). If it ran out of memory and if the kernel thus killed `slock`, then my active session would suddenly be open for everyone who walks past my office -- and that session contains a running `gpg-daemon` with cached signature keys that give you access to virtually every other machine I work on including login credentials as `root`. In other words, if `slock` is suddenly killed on my machine, then that would be _bad news_.

I solve this issue by defining the following bits in my global `configuration.nix`:

```
environment.systemPackages = with pkgs; [ slock ];
security.setuidPrograms = [ "slock" ];
```
