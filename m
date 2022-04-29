From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail [Error: the sandbox is not setuid root]
Date: Fri, 29 Apr 2022 13:47:10 +0000
Message-ID: <15970.c1113331600@nixpkgs.nixlore.dev>
In-Reply-To: <15970@nixpkgs.nixlore.dev>
References: <15970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15970#issuecomment-1113331600
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> let # syntax highlighting
> security.setuidPrograms = [ "firejail" ];
> ```

gives

```
error:
       Failed assertions:
       - The option definition `security.setuidPrograms' in `configuration.nix' no longer has any effect; please remove it.
       Use security.wrappers instead
```

so now its just

```nix
{
  programs.firejail.enable = true;
```


```
$ which firejail
/run/wrappers/bin/firejail

$ stat $(which firejail)
Access: (4511/-r-s--x--x)  Uid: (    0/    root)   Gid: (    0/    root)
```
