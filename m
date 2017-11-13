From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pam_ssh_agent_auth allowing users to define own ssh pubkey
Date: Mon, 13 Nov 2017 16:00:41 +0000
Message-ID: <31611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31611
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security impact: passwordless programmatic elevation of privileges via `sudo` to sudo-defined level.

## Issue description

In [the manpage](http://pamsshagentauth.sourceforge.net/) it says that if `~` or `%h` are used, they enable `allow_user_owned_authorized_keys_file`.

We are using `~`, so that means that if you are using `security.pam.enableSSHAgentAuth = true;`, any program running as a user can use sudo by changing the `~/.authorized_keys` file.

I propose we replace `%` by `/users/%U` or somehow disable `allow_user_owned_authorized_keys_file`.

### Steps to reproduce

```
151 $ ssh-agent bash
140 $ sudo -v
[sudo] password for wmertens:
^C

141 $ ssh-keygen -f test
Generating public/private rsa key pair.
Enter passphrase (empty for no passphrase):
Enter same passphrase again:
Your identification has been saved in test.
Your public key has been saved in test.pub.

142 $ cat test.pub >> .ssh/authorized_keys
143 $ ssh-add test
Identity added: test (test)

144 $ sudo -v
145 $ sudo -l
Matching Defaults entries for wmertens on cap-new:
    env_keep+=TERMINFO_DIRS, env_keep+=TERMINFO, env_keep+=SSH_AUTH_SOCK

User wmertens may run the following commands on cap-new:
    (ALL : ALL) SETENV: ALL
```

## Technical details

* System: 17.03.1840.88604ee33a (Gorilla)

Relevant setting is at https://github.com/NixOS/nixpkgs/blob/ea35bc94bf0efd28e39cf4e8212f7df5b6e78aba/nixos/modules/security/pam.nix#L260

/cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31611
