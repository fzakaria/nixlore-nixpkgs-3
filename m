From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keybase: debug logging is enabled
Date: Wed, 09 May 2018 13:00:22 +0000
Message-ID: <40222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40222
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

journalctl shows many debug messages from keybase. Here is a small sample.
```
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.858395-04:00 ▶ [DEBU keybase json.go:51] 001 + loading config file: /var/lib/sddm/.config/keybase/config.json
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.859585-04:00 ▶ [DEBU keybase json.go:59] 002 No config file found; tried /var/lib/sddm/.config/keybase/config.json
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.860005-04:00 ▶ [DEBU keybase json.go:51] 003 + loading updater config file: /var/lib/sddm/.config/keybase/updater.json
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.860042-04:00 ▶ [DEBU keybase json.go:59] 004 No updater config file found; tried /var/lib/sddm/.config/keybase/updater.json
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.861289-04:00 ▶ [DEBU keybase client.go:119] 005 Using special root CA for api.keybase.io:  -----BEGIN CERTIFICATE----- MIIGmzCCBIOg
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.862098-04:00 ▶ [DEBU keybase globals.go:409] 006 Created Identify2Cache, max age: 5m0s
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.862929-04:00 ▶ [DEBU keybase globals.go:412] 007 Created LinkCache, max size: 65536, clean dur: 1m0s
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.863028-04:00 ▶ [DEBU keybase globals.go:414] 008 Created CardCache, max age: 5m0s
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.863064-04:00 ▶ [DEBU keybase globals.go:416] 009 made a new full self cache
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.863146-04:00 ▶ [DEBU keybase globals.go:418] 00a made a new cached UPAK loader (timeout=10m0s)
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.863251-04:00 ▶ [DEBU keybase globals.go:392] 00b Keybase CLI 1.0.39
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.863268-04:00 ▶ [DEBU keybase globals.go:392] 00c - Built with go1.9.5
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.863276-04:00 ▶ [DEBU keybase globals.go:392] 00d - Visit https://keybase.io for more details
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.865140-04:00 ▶ [DEBU keybase main.go:177] 00e + configureProcesses
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.865221-04:00 ▶ [DEBU keybase main.go:185] 00f | in configureProcesses, is service
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.865254-04:00 ▶ [DEBU keybase main.go:187] 010 | calling AutoInstall
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.867743-04:00 ▶ [DEBU keybase main.go:179] 011 - configureProcesses -> <nil>
May 04 08:07:42 fuzzbomb keybase[1145]: 2018-05-04T08:07:42.867806-04:00 ▶ [DEBU keybase main.go:206] 012 + service starting up; forkType=AUTO
```
I am not testing or debugging keybase, so I would not expect to see these messages in my journal. Can they be disabled?

### Steps to reproduce

n/a

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3243.bca2ee28db4 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3243.bca2ee28db4"`
 - channels(b): `"unstable-18.09pre138871.af55a0c3002"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

keybase version 1.0.39

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40222
