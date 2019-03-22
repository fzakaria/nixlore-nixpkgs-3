From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [git] pick `ssh` from `$PATH` instead of hardcoding our own (less featureful) one
Date: Fri, 22 Mar 2019 18:09:59 +0000
Message-ID: <58132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58132
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't clone a git repository hosted at GitLab using SSH. There isn't any problem downloading the repository over HTTPS or using git provided by Fedora's own repositories. The same problem occurs when trying to clone both public and private repos. The system in freshly installed. I've verified that SSH works by connecting to GitLab using the commenad `ssh -T git@gitlab.com` as described in their documentation[0].

When I try to clone the repository using Nix's git via SSH I get the following error message:

```
Cloning into 'emacs'...
Unsupported Match attribute final
/etc/ssh/ssh_config.d/05-redhat.conf line 3: Bad Match condition
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```

Content of `/etc/ssh/ssh_config.d/05-redhat.conf`:

```
# The options here are in the "Match final block" to be applied as the last
# options and could be potentially overwritten by the user configuration
Match final all
	# Follow system-wide Crypto Policy, if defined:
	Include /etc/crypto-policies/back-ends/openssh.config

	GSSAPIAuthentication yes

# If this option is set to yes then remote X11 clients will have full access
# to the original X11 display. As virtually no X11 client supports the untrusted
# mode correctly we set this to yes.
	ForwardX11Trusted yes

# Send locale-related environment variables
	SendEnv LANG LC_CTYPE LC_NUMERIC LC_TIME LC_COLLATE LC_MONETARY LC_MESSAGES
	SendEnv LC_PAPER LC_NAME LC_ADDRESS LC_TELEPHONE LC_MEASUREMENT
	SendEnv LC_IDENTIFICATION LC_ALL LANGUAGE
	SendEnv XMODIFIERS

# Uncomment this if you want to use .local domain
# Host *.local
```

### Steps to reproduce

These steps mostly describe how I've setup my system. I don't know where in the chain the problem lies.

1. Install Fedora 29 with Plasma.
2. Install Nix with the command `curl https://nixos.org/nix/install | sh`.
3. Install Git with `nix-env -iA nixpkgs.git`
4. Try to clone a private repo from GitLab using the SSH URL.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

- system: `"x86_64-linux"`
- host os: `Linux 4.20.16-200.fc29.x86_64, Fedora, 29 (Twenty Nine)`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.2.1`
- channels(user): `"nixpkgs-19.09pre173147.03050e9749e"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

- `/usr/bin/git --version`: `git version 2.20.1`
- `/nix/store/rsd4vlhc4qmmayjvflds303fy080v1sh-user-environment/bin/git --version`: `git version 2.19.2`

[0]  https://gitlab.com/help/ssh/README#testing-that-everything-is-set-up-correctly

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58132
