From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nzbget service not creating its default configFIle
Date: Thu, 29 Nov 2018 15:17:26 +0000
Message-ID: <51234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51234
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm not sure how the nzbget service could ever have run as intended without a pre-existing config file at `/var/lib/nzbget/nzbget.conf`. The `test` bash function that's used there doesn't seem to do what the author thought it did (checking for the file or directory's existence). So neither the config file nor its parent directory is ever actually created.

PR incoming with proposed fix. 

### Steps to reproduce

Add `services.nzbget.enable = true;` to your nix config and rebuild. The `nzbget` service will fail because its config file doesn't exist.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03pre159472.80738ed9dc0 (Koi)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51234
