From: "bernadinm" <bernadinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: user passwords dont get removed after removing it in configuration.nix
Date: Wed, 03 Oct 2018 21:30:35 +0000
Message-ID: <47813.c426810629@nixpkgs.nixlore.dev>
In-Reply-To: <47813@nixpkgs.nixlore.dev>
References: <47813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47813#issuecomment-426810629
X-GitHub-Login: bernadinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing I found was that if I change a users password directly using `passwd` and rerun `sudo nixos-rebuild switch` it doesn't change it back. 

What is the expected behavior for this? 

Here is the output of this:
```
$ passwd
Changing password for mb.
Current password:
New password:
Retype new password:
passwd: password updated successfully
$
```

```
$ sudo nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
setting up tmpfiles
$
```

Thank you for help!
