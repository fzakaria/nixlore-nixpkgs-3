From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some USB keyboards not working in initrd shell
Date: Tue, 08 Apr 2014 13:58:05 +0000
Message-ID: <2169.c39850560@nixpkgs.nixlore.dev>
In-Reply-To: <2169@nixpkgs.nixlore.dev>
References: <2169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2169#issuecomment-39850560
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before we start maintaining a potentially huge list of PCI ids: can't this be done generically? For instance, nixos-generate-config currently tries to add all USB keyboards automatically:

```
        if (# Mass-storage controller.  Definitely important.
            $class eq "08" ||

            # Keyboard.  Needed if we want to use the
            # keyboard when things go wrong in the initrd.
            ($class eq "03" && $protocol eq "01")
            )
        {
            push @initrdAvailableKernelModules, $module;
        }
```

Do you know what class/protocol these devices have?

BTW, no need to add `usbhid` to the initrd, it's unconditionally added in `kernel.nix`.

P.S. maybe we should not try to be clever and just add all modules listed in /proc/modules to the initrd... No idea how much space that would take though.
