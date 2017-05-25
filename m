From: "nocoolnametom" <nocoolnametom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZNC service config options for Bitlbee control channel produce malformed config file
Date: Thu, 25 May 2017 05:18:42 +0000
Message-ID: <26082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26082
X-GitHub-Login: nocoolnametom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The bitlbee control channel is malformed and requires a newline between the opening and closing tags.  When the channel is enabled it causes a broken configuration file to be built.

### Steps to reproduce

Enable the special bitlbee control channel for a network by using the configuration option `hasBitlbeeControlChannel = true;` in the network options.

I have a fix ready to go: #26081 

## Technical details

* System: NixOS: 17.03.1160.f2c4af4e3b (Gorilla)
* Nix version: 1.11.8
* Nixpkgs version: 17.03.1160.f2c4af4e3b
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26082
