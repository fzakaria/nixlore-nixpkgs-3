From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin is outdated, how to update it?
Date: Sun, 13 Aug 2017 08:50:35 +0000
Message-ID: <28225.c322029954@nixpkgs.nixlore.dev>
In-Reply-To: <28225@nixpkgs.nixlore.dev>
References: <28225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28225#issuecomment-322029954
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I made a firefox overlay [1] which is I have not yet pushed to nixpkgs-mozilla repository.  You can install using the following commands:
```sh
$ cd
$ git clone https://github.com/nbp/nixpkgs-mozilla.git
$ ln -s ~/nixpkgs-mozilla/firefox-overlay.nix ~/.config/nixpkgs/overlays/.
```
Then, as versions changes quite frequently, I do not bother to add them to my user enviroment, and just use the following command (with a shell alias) to start firefox:
```sh
$ nix-shell '<nixpkgs>' -p firefox-beta-bin --command 'firefox -P default'
```
This command will look at Mozilla servers to know what is that latest version, and download the file which contains the checksum and verify that it is correctly signed my the release management team of Mozilla. Once all is verified, it will download the latest version with the expected checksum.

[1] https://github.com/nbp/nixpkgs-mozilla
