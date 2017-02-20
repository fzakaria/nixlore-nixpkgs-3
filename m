From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell with private ssh too verbose
Date: Mon, 20 Feb 2017 23:36:11 +0000
Message-ID: <23028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23028
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
nix-shell when invoked on ssh `src`s is too verbose.


### Steps to reproduce
Use `nix-prefetch-git` to manually pull a private source file using an ssh URL. Call nix-shell on a `default.nix` where `src` uses `fetchGitPrivate`, and `src.url` is of the form `ssh://...` to the pre-fetched source.

```sh
$ nix-shell
trace: Please set your nix-path such that ssh-config-file points to a file that will allow ssh to access private repositories. The builder will not be able to see any running ssh agent sessions unless ssh-auth-sock is also set in the nix-path.

Note that the config file and any keys it points to must be readable by the build user, which depending on your nix configuration means making it readable by the build-users-group, the user of the running nix-daemon, or the user calling the nix command which started the build. Similarly, if using an ssh agent ssh-auth-sock must point to a socket the build user can access.

You may need StrictHostKeyChecking=no in the config file. Since ssh will refuse to use a group-readable private key, if using build-users you will likely want to use something like IdentityFile /some/directory/%u/key and have a directory for each build user accessible to that user.

trace: Please set your nix-path such that ssh-config-file points to a file that will allow ssh to access private repositories. The builder will not be able to see any running ssh agent sessions unless ssh-auth-sock is also set in the nix-path.

Note that the config file and any keys it points to must be readable by the build user, which depending on your nix configuration means making it readable by the build-users-group, the user of the running nix-daemon, or the user calling the nix command which started the build. Similarly, if using an ssh agent ssh-auth-sock must point to a socket the build user can access.

You may need StrictHostKeyChecking=no in the config file. Since ssh will refuse to use a group-readable private key, if using build-users you will likely want to use something like IdentityFile /some/directory/%u/key and have a directory for each build user accessible to that user.
```


## Technical details
`nix-shell`'s man page specifies the following verbosity levels:


           0
               “Errors only”: only print messages explaining why the Nix invocation failed.

           1
               “Informational”: print useful messages about what Nix is doing. This is the default.

           2
               “Talkative”: print more informational messages.

           3
               “Chatty”: print even more informational messages.

           4
               “Debug”: print debug information.

           5
               “Vomit”: print vast amounts of debug information.

I believe the above output should only be displayed for verbosity=1.

### PS
I'd be happy to help out with the resolution if this is accepted. Would be a good "dip my toes in" issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23028
