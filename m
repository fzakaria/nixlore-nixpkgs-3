From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot set up Thunderbird with Gmail on one NixOS machine (but can on another one)
Date: Sat, 28 Jan 2017 13:59:54 +0000
Message-ID: <22229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22229
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A have a dual-boot NixOS and Ubuntu laptop.  I have been mostly using Ubuntu, but i am trying now to configure NixOS to a usable condition.  My main account is shared between Ubuntu and NixOS.  I have many applications, like Thunderbird and Evolution, installed on both, sharing their data and configuration, but i have not yet used them all under NixOS.  This time i tried to use Thunderbird under NixOS, and it complained that it could not connect to Gmail server.  It also didn't download messages from my work email account, without showing any errors however.  I could read the messages which were already downloaded from under Ubuntu. There were other anomalies: i tried to remove my Gmail account, but couldn't, the removal operation silently failed.

**To try to debug this, i created a fresh user account** (under NixOS), installed Thunderbird, and tried to set up my Gmail account. I could not: at the authentication step a window popped up which had nothing inside, except the title, mentioning my Gmail credentials, and a long web address at the top. I could not do anything with this window other than close it, in which case the authentication (OAuth2) failed.

### Steps to reproduce

Try to set up an existing Gmail account in Thunderbird, using its default automatic configuration for Gmail. The authentication step pops up a window with blank interior, which can only be closed, causing the (OAuth2) authentication to fail.

## Technical details

* NixOS: `16.09.1555.3bdec6c`
* Nix version: `1.11.6`
* Nixpkgs version: `16.09.1555.3bdec6c`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22229
