From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcmanfm-qt "Computer" and "Network" locations broken in LXQt desktop
Date: Sat, 12 Nov 2016 13:33:30 +0000
Message-ID: <20363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20363
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On latest NixOS master branch (c2b4a0d2668fda88430e7067245fc63d977ea28c) with the LXQt desktop, clicking on "Computer" or "Network" in the file manager (pcmanfm-qt) gives an error and no output:

![computer ---_002](https://cloud.githubusercontent.com/assets/133602/20238092/6c34dc36-a8e3-11e6-8ef6-1dd410e66d9e.png)

There is no output in the system journal. The error appears only once after starting the file manager process. Clicking a 2nd time gives no error, but no "output" either. Killing the file manager and starting it again results in the error message.

```pcmanfm-qt --help``` does not advertise any debug / verbosity options.

As a data point, pcmanfm-qt works fine when run in my GNOME desktop (NixOS 16.09 + pcmanfm-qt from c2b4a0d). Some missing D-Bus service perhaps?

## Technical details

* System: NixOS 17.03.git.c2b4a0d (Gorilla)
* Nix version: 1.11.4
* Nixpkgs version: c2b4a0d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20363
