From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide a way to change the location of the Xorg authority file
Date: Sat, 30 Apr 2016 15:44:13 +0000
Message-ID: <15110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15110
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have been using a custom location for the so called `.Xauthority` file by setting the `XAUTHORITY` variable in `config.environment.shellinit` script . I'm not sure whether this was respected or programs and services ignored it but somehow they all managed to connect to Xorg.
Now, after the latest unstable channel update, something must have changed because Xorg tries to write the file in the default location and the login manager, services, programs and even games fail to start; it took me a day to realize the problem was the missing authority file.
### Steps to reproduce

Move or delete `$HOME/.Xauthority`, set `XAUTHORITY` to something.
## Technical details
- System: 16.09pre82105.7465bcd (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre82105.7465bcd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15110
