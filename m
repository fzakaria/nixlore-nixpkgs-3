From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Heroku CLI does not work
Date: Sat, 22 Oct 2016 17:54:56 +0000
Message-ID: <19776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19776
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After installing the `heroku` package, the tool downloads the Heroku CLI itself.
The CLI seems to depend on something in cannot find and errors out.

Note that while our version is currently not up-to-date, updating to the latest version made no difference.
### Steps to reproduce
- `nix-env -i heroku`
- `heroku` or `heroku login`

``` bash
~> heroku
sh: /home/nequi/.local/share/heroku/cli/bin/heroku: No such file or directory
 !    Heroku client internal error.
 !    Search for help at: https://help.heroku.com
 !    Or report a bug at: https://github.com/heroku/heroku/issues/new

    Error:       No such file or directory - /home/nequi/.local/share/heroku/cli/bin/heroku (Errno::ENOENT)
    Command:     heroku 
    Version:     heroku-toolbelt/3.43.2 (x86_64-linux) ruby/2.3.1
    Error ID:    a96cd259cc8249b6aa0b9356c9d1b285


    More information in /home/nequi/.heroku/error.log

exit 1
~> heroku login
sh: /home/nequi/.local/share/heroku/cli/bin/heroku: No such file or directory
sh: /home/nequi/.local/share/heroku/cli/bin/heroku: No such file or directory
 !    error getting commands pid 15871 exit 127
exit 1
~> ls -la /home/nequi/.local/share/heroku/cli/bin/heroku 
-rwxrwxr-x 1 nequi users 7254517 Oct 22 13:44 /home/nequi/.local/share/heroku/cli/bin/heroku
~> ldd !$
~> ldd /home/nequi/.local/share/heroku/cli/bin/heroku
/run/current-system/sw/bin/ldd: line 117: /home/nequi/.local/share/heroku/cli/bin/heroku: No such file or directory
exit 1

```
## Technical details
- System: 17.03pre94050.9b2fbb7 (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "17.03pre94121.210b3b3"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19776
