From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shellinabox service: initial implementation
Date: Tue, 30 Jun 2015 15:05:41 +0000
Message-ID: <8573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8573
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Shellinabox](https://code.google.com/p/shellinabox/) is a web server that can export arbitrary command line tools to a web based terminal emulator. The emulator works in any JavaScript and CSS enabled browser. This module allows the shellinabox program to be run as a service.

An example configuration:

``` nix
{
services.shellinabox = {
  enable = true;
  enableSSL = true;
  certDirectory = "/tmp";
  extraOptions = [
    "--port=443"
    "--service /:LOGIN"
    "--service /who:nobody:nogroup:/:${pkgs.coreutils}/bin/who"
  ];
}
```

Serves a login shell at `https://localhost` and shows a list of logged in users at `https://localhost/who`.

The minimal configuration:

``` nix
{ services.shellinabox.enable = true; }
```

results in shellinabox's default behaviour of serving a login shell on port 4200.

A couple of notes:
- When invoked without any command line arguments, shellinaboxd attempts to create an SSL certificate in the current working directory and then falls back to non-SSL mode if it cannot. I didn't want to make any assumptions about what the default "working directory" should be, so I let shellinaboxd fallback to non-SSL mode unless SSL is explicitly enabled in which case a directory or certificate file must be provided.
- Another odd feature of shellinboxd is that, when supplying it with a certificate, it expects a file descriptor as a command line argument. I couldn't think of a way of providing this file descriptor to shellinaboxd other than wrapping it in bash line which first sets the file descriptor before invoking shellinaboxd.

I welcome your feedback.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8573
base-commit: 11756cf7ac70dcf2850def41c6068229a62d110c
