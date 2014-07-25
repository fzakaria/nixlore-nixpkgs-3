From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs tramp sudo does not work
Date: Fri, 25 Jul 2014 09:01:37 +0000
Message-ID: <3368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3368
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Emacs, when I try to open a file with tramp + sudo, Emacs becomes unresponsive. I have to unfreeze it with `C-g`. The _Messages_ buffer contains:

```
Tramp: Waiting for prompts from remote shell
Tramp: Sending Password
Tramp: Waiting for prompts from remote shell
Tramp: Sending command `exec sudo -u root -s -H -p Password:'
Tramp: Opening connection for root@localhost using sudo...done
```

I can run the command `sudo -u root -s -H -p Password:` in a terminal just fine, it opens a shell with root privileges.  I have added the following line in my `init.el` file as explained in the wiki (https://nixos.org/wiki/Emacs_configuration):

``` elisp
(add-to-list 'tramp-remote-path "/run/current-system/sw/bin")
```

But this does not help at all.

On IRC, both @ewemoa and @goibhniu say they can reproduce the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3368
