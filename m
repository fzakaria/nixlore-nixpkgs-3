From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hard-coded /usr/share in canon-cups-ufr2-2.90
Date: Tue, 17 Jan 2017 17:34:03 +0000
Message-ID: <21955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21955
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to set up a Canon printer, and I got this error from CUPS (the job was marked as completed although no printout was produced):

```
completed at
Tue Jan 17 12:09:14 2017 
"src = bidiCommon.c, line = 1085, err = 0¥nI/O warning :
failed to load external entity "/usr/share/cnpkbidi/cnpkbidi_info_003.xml""
```

Of course that `/usr/share/` will cause a problem with Nix. [The derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/cups/drivers/canon/default.nix) goes to some trouble to patch up the paths, but I guess it missed this one. I'm not sure I follow the sequence of binaries that are involved.

### Steps to reproduce

My `configuration.nix`:

```
  services.printing.enable = true;
  services.printing.drivers = [pkgs.canon-cups-ufr2];
```

Then through the `localhost:631` interface I set up a printer at `https://$IP/` and set its PPD to "Canon iR-ADV 4225/4235 UFR II ver.2.9" (`share/cups/model/CNCUPSIRADV4235ZK.ppd`) and tried to send a test page.

## Technical details

* System: nixos 16.09.1465.fd1dbe5 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1465.fd1dbe5"

One other thing I tried is using `strings` to find which executable files in the nix store path hard-code `/usr/share/cnpkbidi`, and it's `lib32/libcanonufr2.so.1.0.0`.

Incidentally, there are also some PPDs that hard-code `/usr/share/ufr2filter`, but not the ones for my printer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21955
