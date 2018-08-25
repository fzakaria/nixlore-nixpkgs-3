From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backtick Glyph (`) overlapping/rendering error in Firefox
Date: Sat, 25 Aug 2018 11:25:17 +0000
Message-ID: <45621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45621
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The backtick glyph (\`) is rendered in a strange way in some input forms in Firefox, esp. on Github, making it a bit weird when quoting stuff in Markup.

It on the one hand is rendered one character to the right overlapping the character at that position and looking like an accent, and it overlaps it self when adding several after another.

E.g. T\`est looks like Tèst.

On my system:

![example](https://user-images.githubusercontent.com/100848/44617820-3c82b980-a86a-11e8-9a8e-1b027673fb00.png)

Block quotes look like this in the Markup editor on github.

![blockquote](https://user-images.githubusercontent.com/100848/44617818-3096f780-a86a-11e8-8cb2-da0ccd96ccc6.png)

Note, that there are three backticks, but they are overlapping.

The issue is present since I set up my system, beginning with 17.03.

### Steps to reproduce

Running Firefox with my [NixOS config](https://github.com/Moredread/nixos-config)... XD

I'm not sure if this is a NixOS issue, but I never had it happen anywhere else

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.18, NixOS, 18.03.133157.fde20125199 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6338_45bcf541`
 - channels(root): `"nixos-18.03.133157.fde20125199, nixos-unstable-18.09pre149415.8395f9aa85e"`
 - channels(addy): `"nixos-18.03, nixos-unstable"` (Linked to root channels)
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
- graphics driver: intel X11 driver with i915 kernel driver

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45621
