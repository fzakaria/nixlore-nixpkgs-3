From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: displaylink driver has broken source URL
Date: Tue, 15 Aug 2017 03:23:23 +0000
Message-ID: <28279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28279
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`displaylink` video driver's direct source URL is broken. It now links to a ToS page:
```
$> curl "http://www.displaylink.com/downloads/file?id=744"                                                                                                                     ~
<!DOCTYPE html>
<!--[if IE 9]><html lang="en" class="ie9"><![endif]-->
...
```
The issue can be resolved by finding a new direct link to the specified driver.

I suspect it will be difficult to scrape this from DisplayLink's website itself, as they now give you a signed AWS link when you download the driver from a browser:
```
http://assets.displaylink.com/live/downloads/software/f744_DisplayLink%20USB%20Graphics%20Software%20for%20Ubuntu%201.3.52.zip?AWSAccessKeyId=AKIAJHGQWPVXWHEDJUEA&Expires=1502767233&Signature=Wbvly0bixErh9f8mOTFd%2BctWPd8%3D
```
It may be possible to generate the `Expires` and `Signature` parameter ourselves, as the `AWSAccessKeyId` seems to remain constant.

Of course, a simpler solution would be to host the drivers on another host.

### Steps to reproduce

1. Be on unstable.
2. Append `displaylink` to `services.xserver.videoDrivers`.

## Technical details

* System: `17.09pre111447.a7c8f5e419 (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.13`
* Nixpkgs version: `"17.09pre111447.a7c8f5e419"`
* Sandboxing enabled: `build-use-sandbox = false`

cc: @abbradar (DisplayLink contributor)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28279
