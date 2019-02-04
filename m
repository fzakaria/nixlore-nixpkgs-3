From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups tries to use executables from /opt/OpenPrinting-Lexmark
Date: Mon, 04 Feb 2019 10:00:11 +0000
Message-ID: <55185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55185
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't get a Lexmark printer (whose driver _is_ part of `postscript-lexmark`) to work. The reason seems to be that CUPS tries to use executables it erroneously expects in `/opt/OpenPrinting-Lexmark/cups/lib/filter` (instead of `${cups-filters}/lib/cups/filters`):

```
Feb 04 10:12:10 uiae cupsd[5084]: MyPrinter: File "/opt/OpenPrinting-Lexmark/cups/lib/filter/-" not available: No such file or directory
Feb 04 10:12:10 uiae cupsd[5084]: MyPrinter: File "/opt/OpenPrinting-Lexmark/cups/lib/filter/-" not available: No such file or directory
…
```

The executable in question is probably the `bannertopdf` utility since the error thrown by the CUPS web interface is `Unsupported format »application/vnd.cups-pdf-banner«`.

I'd be willing to help solving this; however I'm not sure I entirely understand how the `buildEnv` in the CUPS module works or even whether the problem lies there or in the definition of `postscript-lexmark`. 

Also, I'm not sure whether this has something to do with #34543.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.18, NixOS, 19.03pre167858.f2a1a4e93be (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 - I configured CUPS like this:
   ```
   services.printing = {
     enable = true;
     drivers = [ pkgs.gutenprint pkgs.postscript-lexmark ];
   };
   ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55185
