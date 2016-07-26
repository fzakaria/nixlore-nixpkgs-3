From: "cfricke" <cfricke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exec -a broken on coreutils
Date: Tue, 26 Jul 2016 12:55:27 +0000
Message-ID: <17267.c235258469@nixpkgs.nixlore.dev>
In-Reply-To: <17267@nixpkgs.nixlore.dev>
References: <17267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17267#issuecomment-235258469
X-GitHub-Login: cfricke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The curious thing here is that this error message supposedly is not even contained in the bash source code, it's actually a zsh error message.

If I log in as root in a TTY (skipping any xsession, personal profile settings and display manager configuration), with an empty home directory, I get a clean bash shell, where $SHELL, $0 and `ps -p $$` are all referencing bash. Still, I see:

```
$ exec -a name sleep 1
name: unknown program ‘name’
[configuration.txt](https://github.com/NixOS/nixpkgs/files/383845/configuration.txt)
Try 'name --help' for more information.
```

Is there a tool like nix-container that would help to isolate this even further? Attaching my [configuration.txt](https://github.com/NixOS/nixpkgs/files/383846/configuration.txt)
