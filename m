From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Obnoxious vagrant warnings on darwin
Date: Tue, 09 May 2017 11:37:45 +0000
Message-ID: <25640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25640
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Whenever you call vagrant on darwin it produces some warnings regarding some gems that it appears to be using. It appears to work fine, but this is fairly obnoxious and makes it unpleasant to parse the output.

This is mostly a cosmetic/UX experience as such output is a little alarming. I wish I knew more about Ruby so I could fix it meself, but I figured making an issue for this was appropriate.

### Steps to reproduce
On darwin:

    nix-shell -p vagrant
    vagrant

You will see the following

```
Ignoring ffi-1.9.14 because its extensions are not built.  Try: gem pristine ffi --version 1.9.14
Ignoring nokogiri-1.6.7.1 because its extensions are not built.  Try: gem pristine nokogiri --version 1.6.7.1
Ignoring unf_ext-0.0.7.2 because its extensions are not built.  Try: gem pristine unf_ext --version 0.0.7.2
Ignoring wdm-0.1.1 because its extensions are not built.  Try: gem pristine wdm --version 0.1.1
...
```


## Technical details

* System: darwin
* Nix version: 1.11.9
* Nixpkgs version: 17.09pre107131.c882b967c1
* Sandboxing enabled: No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25640
