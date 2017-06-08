From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow setting timezone via timedatectl
Date: Thu, 08 Jun 2017 13:42:51 +0000
Message-ID: <26469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26469
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'd like to be able to set my timezone using timedatectl, as I'm not always in the same timezone with my laptop and don't think its configuration should have to reflect my current location. https://github.com/NixOS/systemd/commit/f65b136cc0629c4f94c65b72ee1cdcac40c8286b hardcodes prevention of setting the time zone via this mechanism (and also causes #14877). It would be nice to refine this code to allow setting time and timezone via `timedatectl`.

In fact, I'm not sure the timezone should live in the NixOS config at all. Any thoughts on that?

### Steps to reproduce

`timedatectl set-timezone Europe/London`

## Technical details

- System: 17.03.1264.9ed5dbafe3 (Gorilla)
- Nix version: nix-env (Nix) 1.11.8
- Nixpkgs version: "17.03.1264.9ed5dbafe3"
- Sandboxing enabled:  true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26469
