From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssh pubkey login not working
Date: Sun, 08 Nov 2015 22:05:07 +0000
Message-ID: <10904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10904
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have set my public key in `configuration.nix` like this:

`users.extraUsers.root.openssh.authorizedKeys.keys = [ "ssh-rsa AAAA... davidak" ];`

the [options page](http://nixos.org/nixos/options.html) says that the option is `users.users.<name?>.openssh.authorizedKeys.keys` but it also don't work.

if i try to login i get a password prompt:
```
$ ssh -v server
[...]
debug1: Authentications that can continue: publickey,password,keyboard-interactive
debug1: Next authentication method: publickey
debug1: Offering RSA public key: /Users/davidak/.ssh/id_rsa
debug1: Authentications that can continue: publickey,password,keyboard-interactive
debug1: Offering RSA public key: /Users/davidak/.ssh/id_rsa_git
debug1: Authentications that can continue: publickey,password,keyboard-interactive
debug1: Trying private key: /Users/davidak/.ssh/id_dsa
debug1: Next authentication method: keyboard-interactive
Password:
```
the key is in `/etc/ssh/authorized_keys.d/root` but in 3 lines, is that correct?
```
ssh-rsa
AAAA...
davidak

```
NixOS 15.09 but i had it also with 14.12.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10904
