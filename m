From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox non-ESR cannot access microphone
Date: Fri, 10 Mar 2017 12:12:14 +0000
Message-ID: <23702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23702
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
(originally reported by @rardiol on IRC some months ago, then encountered by me as well)
Firefox seem unable to access the microphone, some online tests report that the system doesn't have a microphone while it actually does, other tests hang.
Installing firefox ESR 

I don't have a webcam so I don't know whether this applies to it or to the audio part only. Also I don't know if this is an upstream bug or if it applies to nixos only.

### Steps to reproduce

nix-env -i nixos.firefox → installs firefox 51.0.1 at present
go to some online tests like https://www.onlinemictest.com/ or https://www.webrtc-experiment.com/RecordRTC/ and see them not working

nix-env -e firefox
nix-env -iA nixos.firefox-esr -> installs 45.7.0
same tests can access microphone

## Technical details

* System: 16.09.1827.f89ab94 (Flounder)
* Nix version: 1.11.7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23702
