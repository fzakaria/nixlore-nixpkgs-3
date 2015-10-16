From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plugin "fancy" in Claws Mail is not working
Date: Fri, 16 Oct 2015 17:21:08 +0000
Message-ID: <10421.c148777290@nixpkgs.nixlore.dev>
In-Reply-To: <10421@nixpkgs.nixlore.dev>
References: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421#issuecomment-148777290
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wedens, I'm assuming you're running NixOS and not just Nix on Arch.  Can you please post the output of the following:

```
$ nixos-version
$ sudo nix-channel --list
$ ls -l $(which claws-mail)
$ nix-store -qR $(which claws-mail) | grep webkit
$ grep -C3 plugin ~/.claws-mail/clawsrc
$ cat ~/.claws-mail/clawsrc | perl -ne 'if (/^\[/) {$p = !!/\[fancy]/i;} if ($p) {print}'
```

Does it show the source for all HTML emails?  If you start Claws from a terminal, does it print anything when you try to open the an HTML message for the first time?
