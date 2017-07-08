From: "fromheten" <fromheten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-shell -p sl` does not work when `su`-ing into a non-login shell. (`Can't locate utf8.pm`)
Date: Sat, 08 Jul 2017 11:48:33 +0000
Message-ID: <27238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27238
X-GitHub-Login: fromheten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nix-shell -p $PROGRAM` will fail when running in a shell created by `su <username>` (as opposed to `su - <username>`).

### Steps to reproduce

On [my system](http://www.martinjosefsson.com/linux/nixos/intel/nuc/server/2017/04/15/Building_a_NixOS_server_from_a_Intel_NUC.html):

* Have 2 users
* SSH from my laptop to the Nixos server, first user
* `$ su seconduser`
* `$ nix-shell -p git`
```
$ nix-shell -p git
Can't locate utf8.pm:   /home/x/.nix-profile/lib/perl5/site_perl/utf8.pm: Permission denied at /run/current-system/sw/bin/nix-shell line 3.
BEGIN failed--compilation aborted at /run/current-system/sw/bin/nix-shell line 3.
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
x@MacBook-Pro:~$ ssh nuc
Enter passphrase for key '/Users/x/.ssh/id_x_nuc_nixos': 
Last login: Sat Jul  8 11:19:02 2017 from 192.168.2.105

[x@nixos:~]$ nixos-version 
17.03.945.5acb454e2a (Gorilla)

[x@nixos:~]$ nix-env --version
nix-env (Nix) 1.11.8

[x@nixos:~]$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.945.5acb454e2a"

[x@nixos:~]$ grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = false
```
## IRC log - conversation from #nixos@freenode today Sat 8. Times are in CET (Berlin, DE)
```
[Sat Jul  8 2017]
<ioajewf> Hi! Nixos-loving newbie here. I've created a second user account (by
          editing /etc/nixos/configuration.nix). When in the new account I
          want to use nix-shell -p. It tells me it can't locate utf8.pm -
          which sounds crazy to me. This is the output I get:
          https://pastebin.com/raw/H4ifG6gq. I suspect a chmod is needed - but
          am wondering if this is a known error or if I screwed up especially
          bad?                                                          [12:46]
```
### Output from https://pastebin.com/raw/H4ifG6gq
```
nix-shell -p git
Can't locate utf8.pm:   /home/x/.nix-profile/lib/perl5/site_perl/utf8.pm: Permission denied at /run/current-system/sw/bin/nix-shell line 3.
BEGIN failed--compilation aborted at /run/current-system/sw/bin/nix-shell line 3.
```
```
<gchristensen> ioajewf: as your new user, what does the env var $NIX_REMOTE
               contain?                                                 [12:49]
<ioajewf> gchristensen: $ echo $NIX_REMOTE                              [12:50]
<ioajewf> daemon
<gchristensen> hmmm how did you log in as this user?
<ioajewf> I log into my first user (named "x") via SSH - then I did sudo to
          get to the new user                                           [12:51]
<ioajewf> su
<ioajewf> not sudo - su. Sorry
<gchristensen> oh! there we go :)                                       [12:52]
<gchristensen> ioajewf: maybe try doing `sudo su theaccount -`
<ioajewf> gchristensen: Thank you. It gives a different error - still does not
          work. This is the error I get: https://pastebin.com/raw/HeFVwB7s
                                                                        [12:55]
```
### Output from https://pastebin.com/raw/HeFVwB7s
```
$ sudo su monero - 
[sudo] password for x: 
Sorry, try again.
[sudo] password for x: 
bash: cannot set terminal process group (-1): Inappropriate ioctl for device
bash: no job control in this shell

# Changing users was successful - am now new user
$ nix-shell -p git
bash: cannot set terminal process group (10498): Inappropriate ioctl for device
bash: no job control in this shell
```
```
<gchristensen> exciting ...
<ioajewf> Happy one of us thinks so ;-)
<gchristensen> can you (as x, and then as newuser) run `env | grep NIX` and
               paste those separately?
<ioajewf> gchristensen: They look very different!
          https://pastebin.com/raw/H21UVXdu
```
### Output from https://pastebin.com/raw/H21UVXdu
```
$ whoami
x

$ env | grep NIX
NIX_REMOTE=daemon
NIX_PROFILES=/run/current-system/sw /nix/var/nix/profiles/default /home/x/.nix-profile
NIX_PATH=nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
NIX_OTHER_STORES=/run/nix/remote-stores/*/nix
NIX_ENFORCE_NO_NATIVE=1
NIX_CONF_DIR=/etc/nix
NIX_STORE=/nix/store
IN_NIX_SHELL=1
NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/x
NIX_LDFLAGS=-rpath /nix/store/sbqw3qsx3rsw428m8sym4qsi0wxifhlb-shell/lib64 -rpath /nix/store/sbqw3qsx3rsw428m8sym4qsi0wxifhlb-shell/lib 
NIX_BUILD_CORES=1
NIXPKGS_CONFIG=/etc/nix/nixpkgs-config.nix
NIX_BUILD_TOP=/run/user/1000

$ sudo su monero - 

$ whoami
monero

$ env | grep NIX
NIX_REMOTE=daemon
NIX_PROFILES=/run/current-system/sw /nix/var/nix/profiles/default /home/monero/.nix-profile
NIX_PATH=nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
NIX_OTHER_STORES=/run/nix/remote-stores/*/nix
NIX_CONF_DIR=/etc/nix
NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/monero
NIXPKGS_CONFIG=/etc/nix/nixpkgs-config.nix
```
```
<gchristensen> ioajewf: are you in a nix-shell when you sudo su?        [12:58]
<ioajewf> gchristensen: I don't think so - my prompt looks like
          "[monero@nixos:~]$ " and usually when in nix-shell there are a few
          more "[" and "]" around that. Just fresh of SSH from my laptop to my
          home server, running Nixos
<gchristensen> ioajewf: when you ran the whoami for x, were you in a nix
               shell?
<ioajewf> No - the whole paste is unadultered, except for the prompt being
          shortened to a "$".
<ioajewf> gchristensen:                                                 [13:01]
<gchristensen> ioajewf: I believe you, but the environment for x shows things
               that are usually only present in a nix shell -- most notably
               IN_NIX_SHELL=1
<gchristensen> so I'm curious if you're accidentally getting in to a nix shell
               somehow                                                  [13:02]
<ioajewf> gchristensen: Will create a new SSH session and re-run those
          commands. Is nix-shell not supposed to be nesting? When running as
          x, I often nest it with success (a reason why I adore this
          distro...). Brb with a new paste :)                           [13:03]
<gchristensen> ioajewf: let's get you fixed, then we can test :)
<ioajewf> gchristensen: OK - here is the paste. Ran a nix-shell in the end and
          included that. https://pastebin.com/raw/KqrG7iTN
```
### Output from https://pastebin.com/raw/KqrG7iTN
```
# Absolutely fresh SSH session

x@MacBook-Pro:~$ ssh nuc
Enter passphrase for key '/Users/x/.ssh/id_x_nuc_nixos': 
Last login: Sat Jul  8 10:28:56 2017 from 192.168.2.105

[x@nixos:~]$ whoami
x

[x@nixos:~]$ env | grep NIX
NIX_REMOTE=daemon
NIX_PROFILES=/run/current-system/sw /nix/var/nix/profiles/default /home/x/.nix-profile
NIX_PATH=nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
NIX_OTHER_STORES=/run/nix/remote-stores/*/nix
NIX_CONF_DIR=/etc/nix
NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/x
NIXPKGS_CONFIG=/etc/nix/nixpkgs-config.nix

[x@nixos:~]$ sudo su monero - 
[sudo] password for x: 
bash: cannot set terminal process group (-1): Inappropriate ioctl for device
bash: no job control in this shell

[monero@nixos:/home/x]$ whoami
monero

[monero@nixos:/home/x]$ env | grep NIX
NIX_REMOTE=daemon
NIX_PROFILES=/run/current-system/sw /nix/var/nix/profiles/default /home/monero/.nix-profile
NIX_PATH=nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
NIX_OTHER_STORES=/run/nix/remote-stores/*/nix
NIX_CONF_DIR=/etc/nix
NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/monero
NIXPKGS_CONFIG=/etc/nix/nixpkgs-config.nix

[monero@nixos:/home/x]$ nix-shell -p sl
error: couldn't open current directory: Permission denied
(use ‘--show-trace’ to show detailed location information)
cannot chdir to /home/x from /tmp/nix-shell.wPDht8: Permission denied, aborting. at /nix/store/0355ax6rzgv7fz1n4gg8sn501hws7i75-perl-5.22.2/lib/perl5/5.22.2/File/Temp.pm line 784.
```
```
<gchristensen> ioajewf: hmm what if you first `cd` out of /home/x, then run
               nix-shell as monero?                                     [13:08]
<ioajewf> gchristensen: So this works: https://pastebin.com/raw/WLe6CQaC. I
          did the same when changing user with `su monero` rather than `sudo
          su monero -`. With `su monero` I get this output again:
          https://pastebin.com/raw/Q632uHfd
```
### Output from https://pastebin.com/raw/WLe6CQaC
```
[monero@nixos:/home/x]$ cd ~

[monero@nixos:~]$ nix-shell -p sl
these paths will be fetched (0.01 MiB download, 0.02 MiB unpacked):
  /nix/store/r830ycsqxv6j4jdfa4sq8wh7303mijr8-sl-5.02
fetching path ‘/nix/store/r830ycsqxv6j4jdfa4sq8wh7303mijr8-sl-5.02’...

*** Downloading ‘https://cache.nixos.org/nar/0rc8bd6654fx4w204kbi2b7599qimnnmwb0kix7448z44hzxwqkd.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/r830ycsqxv6j4jdfa4sq8wh7303mijr8-sl-5.02’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5864  100  5864    0     0   5774      0  0:00:01  0:00:01 --:--:--  6140

bash: cannot set terminal process group (10704): Inappropriate ioctl for device
bash: no job control in this shell

[nix-shell:~]$ sl



                              (  ) (@@) ( )  (@)  ()    @@    O     @     O     @      O
                         (@@@)
                     (    )
                  (@@@@)

                (   )
             ====        ________                ___________
         _D _|  |_______/        \__I_I_____===__|_________|
          |(_)---  |   H\________/ |   |        =|___ ___|      _________________
          /     |  |   H  |  |     |   |         ||_| |_||     _|                \_____A
         |      |  |   H  |__--------------------| [___] |   =|                        |
         | ________|___H__/__|_____/[][]~\_______|       |   -|                        |
         |/ |   |-----------I_____I [][] []  D   |=======|____|________________________|_
       __/ =| o |=-~~\  /~~\  /~~\  /~~\ ____Y___________|__|__________________________|_
        |/-=|___|=    ||    ||    ||    |_____/~\___/          |_D__D__D_|  |_D__D__D_|
         \_/      \O=====O=====O=====O_/      \_/               \_/   \_/    \_/   \_/
```
### Output from https://pastebin.com/raw/Q632uHfd
```
\[\][nix-shell:~]$\[\] ^C
Session terminated, terminating shell...

\[\][nix-shell:~]$\[\]  ...killed.

[x@nixos:~]$ ^C

[x@nixos:~]$ ^C

[x@nixos:~]$ whoami
x

[x@nixos:~]$ su monero
Password: 

[monero@nixos:/home/x]$ cd ~

[monero@nixos:~]$ nix-shell -p monero
Can't locate utf8.pm:   /home/x/.nix-profile/lib/perl5/site_perl/utf8.pm: Permission denied at /run/current-system/sw/bin/nix-shell line 3.
BEGIN failed--compilation aborted at /run/current-system/sw/bin/nix-shell line 3.
```
```
<sphalerite> ioajewf: what does `readlink -f /dev/stdin` say in the plain SSH
             session?                                                   [13:15]
<gchristensen> ioajewf: ok, try doing exactly that again, except before doing
               the `su` do 'echo $IN_NIX_SHELL'
<ioajewf> sphalerite: gchristensen: Thanks both of you. Here are the results:
          https://pastebin.com/raw/cHMJuveV                             [13:17]
```
### Output from  https://pastebin.com/raw/cHMJuveV
```
[x@nixos:~]$ logout
Connection to 192.168.2.110 closed.
x@MacBook-Pro:~$ ssh nuc
Enter passphrase for key '/Users/x/.ssh/id_x_nuc_nixos': 
Last login: Sat Jul  8 11:03:42 2017 from 192.168.2.105

[x@nixos:~]$ readlink -f /dev/stdin
/dev/pts/0

[x@nixos:~]$ echo $IN_NIX_SHELL


[x@nixos:~]$ # Not in nix shell - just plain SSH into here.

[x@nixos:~]$ su monero
Password: 

[monero@nixos:/home/x]$ nix-shell -p sl
Can't locate utf8.pm:   /home/x/.nix-profile/lib/perl5/site_perl/utf8.pm: Permission denied at /run/current-system/sw/bin/nix-shell line 3.
BEGIN failed--compilation aborted at /run/current-system/sw/bin/nix-shell line 3.

[monero@nixos:/home/x]$ sl
sl: command not found

[monero@nixos:/home/x]$
```
```
<sphalerite> What if you use su - monero rather than just su monero?    [13:18]
<gchristensen> ioajewf: man ... I'm running out of ideas ... what if you
               pasted the output of: ls -la /home/monero/.nix*
<domenkozar> gchristensen: we can enumerate the benefits                [13:20]
<domenkozar> that might trigger more testers :
<ioajewf> sphalerite: What the hell?!?!? https://pastebin.com/raw/xfib6fZV
          Worked flawlessly with the dash "-" added
```
### Output from https://pastebin.com/raw/xfib6fZV
```
[x@nixos:~]$ logout
Connection to 192.168.2.110 closed.
x@MacBook-Pro:~$ ssh nuc
Enter passphrase for key '/Users/x/.ssh/id_x_nuc_nixos': 
Last login: Sat Jul  8 11:03:42 2017 from 192.168.2.105

[x@nixos:~]$ readlink -f /dev/stdin
/dev/pts/0

[x@nixos:~]$ echo $IN_NIX_SHELL


[x@nixos:~]$ # Not in nix shell - just plain SSH into here.

[x@nixos:~]$ su monero
Password: 

[monero@nixos:/home/x]$ nix-shell -p sl
Can't locate utf8.pm:   /home/x/.nix-profile/lib/perl5/site_perl/utf8.pm: Permission denied at /run/current-system/sw/bin/nix-shell line 3.
BEGIN failed--compilation aborted at /run/current-system/sw/bin/nix-shell line 3.

[monero@nixos:/home/x]$ sl
sl: command not found

[monero@nixos:/home/x]$
```
```
<gchristensen> :o :D                                                    [13:21]
<sphalerite> Makes it a login shell, which means it'll source the profile
<ioajewf> gchristensen: https://pastebin.com/raw/bAPSBB5i
```
### Output from https://pastebin.com/raw/bAPSBB5i
```
[nix-shell:~]$ ls -la /home/monero/.nix*
lrwxrwxrwx 1 monero users   45 Jul  8 10:52 /home/monero/.nix-profile -> /nix/var/nix/profiles/per-user/monero/profile

/home/monero/.nix-defexpr:
total 8
drwxr-xr-x 2 monero users 4096 Jul  8 10:52 .
drwx------ 3 monero users 4096 Jul  8 10:52 ..
lrwxrwxrwx 1 monero users   44 Jul  8 10:52 channels_root -> /nix/var/nix/profiles/per-user/root/channels
```
```
<gchristensen> sphalerite: why didn't sudo su - nix-shell do that?
<ioajewf> sphalerite: :O I didn't know that - thank you very much.
<sphalerite> As a rule of thumb, to log in as a user — always use su - user
             or sudo -iu user
<ioajewf> gchristensen: no idea...
<sphalerite> sudo + su = chaos
<gchristensen> ioajewf: can you please please please open an issue on
               github.com/nixos/nixpkgs and describe your problem and this
               solution?
<gchristensen> especially mentioning the "Can't locate utf8.pm:
               /home/x/.nix-profile/lib/perl5/site_perl/utf8.pm: Permission
               denied at /run/current-system/sw/bin/nix-shell", maybe even in
               the title of the issue
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27238
