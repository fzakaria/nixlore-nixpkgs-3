From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spotify segfault
Date: Sat, 24 Dec 2016 18:52:08 +0000
Message-ID: <21394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21394
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When starting `spotify` the login window is displayed. Clicking `login` after entering any user name and password leads to a segfault.


### Steps to reproduce
1. Start spotify
2. Enter username & password
3. Click `login`


## Technical details

* System: 16.09.1338.5d03aab (Flounder)
* Nix version: 1.11.4
* Nixpkgs version: 16.09.1338.5d03aab

Not sure if this is going to be of any use but here is the stdout output:
```
/run/current-system/sw/bin/spotify: /nix/store/14vihkfpymi5887ghi9wfp6inh73mrq8-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libssl.so.1.0.0: no version information available (required by /run/current-system/sw/bin/spotify)
/run/current-system/sw/bin/spotify: /nix/store/14vihkfpymi5887ghi9wfp6inh73mrq8-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libcrypto.so.1.0.0: no version information available (required by /run/current-system/sw/bin/spotify)
/run/current-system/sw/bin/spotify: /nix/store/3g2dmgcxwm6xxf5z2ybb7cjg430xr1js-curl-7.51.0/lib/libcurl.so.4: no version information available (required by /run/current-system/sw/bin/spotify)
/nix/store/14vihkfpymi5887ghi9wfp6inh73mrq8-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped: /nix/store/14vihkfpymi5887ghi9wfp6inh73mrq8-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libssl.so.1.0.0: no version information available (required by /nix/store/14vihkfpymi5887ghi9wfp6inh73mrq8-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped)
/nix/store/14vihkfpymi5887ghi9wfp6inh73mrq8-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped: /nix/store/14vihkfpymi5887ghi9wfp6inh73mrq8-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libcrypto.so.1.0.0: no version information available (required by /nix/store/14vihkfpymi5887ghi9wfp6inh73mrq8-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped)
/nix/store/14vihkfpymi5887ghi9wfp6inh73mrq8-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped: /nix/store/3g2dmgcxwm6xxf5z2ybb7cjg430xr1js-curl-7.51.0/lib/libcurl.so.4: no version information available (required by /nix/store/14vihkfpymi5887ghi9wfp6inh73mrq8-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped)
[1224/194725:ERROR:main_delegate.cc(752)] Could not load cef_extensions.pak
/proc/self/exe: /nix/store/14vihkfpymi5887ghi9wfp6inh73mrq8-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libssl.so.1.0.0: no version information available (required by /proc/self/exe)
/proc/self/exe: /nix/store/14vihkfpymi5887ghi9wfp6inh73mrq8-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libcrypto.so.1.0.0: no version information available (required by /proc/self/exe)
/proc/self/exe: /nix/store/3g2dmgcxwm6xxf5z2ybb7cjg430xr1js-curl-7.51.0/lib/libcurl.so.4: no version information available (required by /proc/self/exe)
[1224/194725:ERROR:main_delegate.cc(752)] Could not load cef_extensions.pak
[1224/194743:ERROR:PlatformKeyboardEvent.cpp(94)] Not implemented reached in static bool blink::PlatformKeyboardEvent::currentCapsLockState()
Segmentation fault

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21394
