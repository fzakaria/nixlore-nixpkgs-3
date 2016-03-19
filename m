From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-mime query filetype does not work
Date: Sat, 19 Mar 2016 19:07:24 +0000
Message-ID: <14060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14060
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: `Linux igor-pc 4.4.5 #1-NixOS SMP Wed Mar 9 23:35:58 UTC 2016 x86_64 GNU/Linux`
- System: `16.09.git.a1de225 (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.09pre78848.9549257"`
## Describe your issue here

`xdg-open main.pdf` leads to error:

``` bash
[21:13] igor@igor-pc build (corrections *) $ xdg-open main.pdf
xdg-mime: mimetype argument missing
Try 'xdg-mime --help' for more information.
```
### Expected result

`xdg-mime query filetype` should correctly recognize file type (as through `file -i` command), but it fails with error 4

``` bash
[21:53] igor@igor-pc build (corrections *) $ XDG_UTILS_DEBUG_LEVEL=2 xdg-mime query filetype main.pdf 
Running /nix/store/hciv80alfrkqq5dxhqh2xl4nnf2dlpkv-file-5.25/bin/file --brief --dereference --mime-type "/home/igor/Dissertation/build/main.pdf"
[21:54] igor@igor-pc build (corrections *) $ echo $?
4
[21:54] igor@igor-pc build (corrections *) $ file -i main.pdf 
main.pdf: application/pdf; charset=binary
```
### Actual result

`xdg-mime` should return `application/pdf` for pdf-file as `file` command.
### Steps to reproduce

Described above. I noticed that for installed xdg-utility `xdg-mime` is just a bash script and there is `/ust/bin/file` command inside `info_generic()` funtion. `which xdg-mime | xargs less -N` gives

``` bash
643
644 info_generic()
645 {
646     if mimetype --version >/dev/null 2>&1; then
647         DEBUG 1 "Running mimetype --brief --dereference \"$1\""
648         mimetype --brief --dereference "$1"
649     else
650         DEBUG 1 "Running /nix/store/hciv80alfrkqq5dxhqh2xl4nnf2dlpkv-file-5.25/bin/file --brief --dereference --mime-type \"$1\""
651         /usr/bin/file --brief --dereference --mime-type "$1" 2> /dev/null
652     fi
653 
```

May be this is the reason.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14060
