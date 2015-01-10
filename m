From: "RafalBabinicz" <RafalBabinicz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh : promptinit and compinit definition files not found
Date: Sat, 10 Jan 2015 18:26:35 +0000
Message-ID: <5571.c69466145@nixpkgs.nixlore.dev>
In-Reply-To: <5571@nixpkgs.nixlore.dev>
References: <5571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5571#issuecomment-69466145
X-GitHub-Login: RafalBabinicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump.
Today I upgraded to _nixos-15.05pre55818.173f41c_ (and after that to _15.05.git.c68ed69M_). Unfortunately, I forgot to check Issues page before that.

This is what I have:

## zsh’s FPATH

[zsh: profile-relative functions path · 766207c · NixOS/nixpkgs · GitHub](https://github.com/NixOS/nixpkgs/commit/766207ca1d52db37df5ca17b9bd3bd21a03dfafd)
gives **'/etc/zshrc:12: promptinit: function definition file not found'**

### Investigating (after reverting 766207c)

```
>echo $FPATH
/home/kmicu/fpath:/usr/local/share/zsh/site-functions:/nix/store/m6xrbr4p1nkd9zirdi3gnpjwqmy6yax1-zsh-5.0.7/share/zsh/site-functions:/nix/store/m6xrbr4p1nkd9zirdi3gnpjwqmy6yax1-zsh-5.0.7/share/zsh/5.0.7/functions
```

Checking each path:

```
> ls /home/kmicu/fpath
prompt_pure_setup
```

this is from my personal .zshrc.

```
 > ls /usr/local/share/zsh/site-functions
```

gives no such directory.

```
> ls /nix/store/m6xrbr4p1nkd9zirdi3gnpjwqmy6yax1-zsh-5.0.7/share/zsh/site-functions
```

gives empty directory.

```
> ls -all /nix/store/m6xrbr4p1nkd9zirdi3gnpjwqmy6yax1-zsh-5.0.7/share/zsh/5.0.7/functions
```

gives

```
total 5508
dr-xr-xr-x 1 root root  17412 Jan  1  1970 .
dr-xr-xr-x 1 root root     40 Jan  1  1970 ..
-r--r--r-- 1 root root   2809 Jan  1  1970 _a2ps
-r--r--r-- 1 root root    487 Jan  1  1970 _a2utils
…
-r--r--r-- 1 root root   1939 Jan  1  1970 prompt_fire_setup
-r--r--r-- 1 root root   5942 Jan  1  1970 promptinit
-r--r--r-- 1 root root   3307 Jan  1  1970 promptnl
…
-r--r--r-- 1 root root   6093 Jan  1  1970 _zypper
```

### Workaround

For now just revert 766207c

```
environment.profileRelativeEnvVars =
{ FPATH = [ "/share/zsh/site-functions" ]; };
```

### Additional info

```
nixos-version
15.05.git.c68ed69M (Dingo)

zsh --version
zsh 5.0.7 (x86_64-unknown-linux-gnu)
```
