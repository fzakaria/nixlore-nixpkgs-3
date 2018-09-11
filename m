From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: adding widevine CDM support for qutebrowser
Date: Tue, 11 Sep 2018 03:00:48 +0000
Message-ID: <46506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46506
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a package, `widevine-cdm`, mostly taken from the Chromium plugin:

https://gist.github.com/73880669d67a02fcb64e447f8c077fc9

And an overlay for `qutebrowser`:
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

rec {
  qutebrowser = pkgs.qutebrowser.overrideAttrs (super: {
    propagatedBuildInputs = super.propagatedBuildInputs ++ [ widevine-cdm ];
    postFixup = ''
      ${super.postFixup}
      wrapProgram $out/bin/qutebrowser --add-flags "--set qt.args [ppapi-widevine-path=${widevine-cdm}/usr/lib/qt/plugins/ppapi/libwidevinecdmadapter.so]"
    '';
  });
}
```
But trying to watch Netflix gets me this error:
```
[1:1:0910/214639.789895:ERROR:ppapi_thread.cc(317)] Failed to load Pepper module from /nix/store/9mqb31wvfx7wqargrh245h33gp3myir0-widevine-cdm-18.0.0.233/usr/lib/qt/plugins/ppapi/libwidevinecdmadapter.so (error: /nix/store/9mqb31wvfx7wqargrh245h33gp3myir0-widevine-cdm-18.0.0.233/usr/lib/qt/plugins/ppapi/libwidevinecdmadapter.so: cannot open shared object file: Operation not permitted)
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.69, NixOS, 19.03.git.571c6c6 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(sean): `"nixos-19.03pre151837.ca2ba44cab4"`
 - channels(root): `"nixos-19.03pre151837.ca2ba44cab4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46506
