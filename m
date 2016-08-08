From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: byzanz fails to record video
Date: Mon, 08 Aug 2016 17:21:18 +0000
Message-ID: <17599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17599
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou
## Issue description

byzanz fails to record webm and ogg
### Steps to reproduce

```
byzanz-record out.ogg                                                                                                                         ~

** (byzanz-record:19274): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Error during recording: no element "appsrc"
```

```
byzanz-record out.webm                                                                                                                        ~

** (byzanz-record:19297): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Error during recording: no element "appsrc"
```

gif works despite the warning

```
byzanz-record out.gif                                                                                                                       ~

** (byzanz-record:19427): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
```
## Technical details
- System: NixOs 16.09pre87999.20f009d (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: byzanz-0.2.3.alpha

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17599
