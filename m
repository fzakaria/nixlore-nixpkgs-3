From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromecast doesn't work with NixOS firewall enabled
Date: Fri, 02 Nov 2018 05:21:24 +0000
Message-ID: <49630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49630
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

AFAICT, I have to disable the NixOS firewall to get Chromecast to work from Google Chrome to my Chromecast device.

(AFAIK, Chromium and Chromecast don't play well together, regardless of OS/firewall, just as a refernce.)

FWIW, someone was asking about VLC -> Chromecast casting, but I haven't managed to get that working at all.

Maybe we could fix with a module or something that can do the right changes to the firewall? I wouldn't have thought it would be an issue, but maybe the firewall is filtering the upnp that Chromecast uses for discovery. I'll investigate more later.

### Steps to reproduce

Install `google-chrome`. Try to chromecast to a local device. You won't be able to find them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49630
