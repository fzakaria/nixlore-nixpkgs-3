From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The piwik documentation for setting up the database don't work for any mysql packages in nixpkgs.
Date: Fri, 28 Jul 2017 05:21:02 +0000
Message-ID: <27703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27703
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The documentation mentions that we can use ALTER USER to set up the authentication for the piwik user.

That can't be done with MySQL 5.7 because of #24400, and that command is not supported in MySQL 5.5 or any of the versions of mariadb in nixpkgs.

### Steps to reproduce

Try to set up the database by following the documentation.

I had more luck following this:
https://github.com/NixOS/nixpkgs/issues/25266#issuecomment-302988959
but I'm having other issues after that.

I'm pretty keen to see this up and running, so let me know if there's other things I should be trying :)

## Technical details

* System: NixOS 17.03.1606.6bf7904140 (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs versions: nixpkgs:"17.03.1606.6bf7904140" unstable:"17.09pre111304.5328102325"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27703
