From: "aaronchall" <aaronchall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add my .vimrc straight to config file?
Date: Tue, 08 Dec 2020 03:03:20 +0000
Message-ID: <26754.c740340672@nixpkgs.nixlore.dev>
In-Reply-To: <26754@nixpkgs.nixlore.dev>
References: <26754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26754#issuecomment-740340672
X-GitHub-Login: aaronchall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes.
> 
> ```
>   environment.etc."vimrc".text = ''
>     syntax on
>     set hidden
>   '';
> ```

environment.etc."vimrc".text doesn't seem to work because vim uses e.g. (from `man vim`):

```
       /nix/store/qx3f6nrqgsb0y0sswy4zdw0sv86dwk9x-vim-8.2.0013/share/vim/vimrc
                      System wide Vim initializations.
```
