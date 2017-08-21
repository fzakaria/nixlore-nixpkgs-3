From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration is impure
Date: Mon, 21 Aug 2017 14:52:19 +0000
Message-ID: <28443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28443
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When executing switch-to-configuration in a pure environment it fails:

### Steps to reproduce

I am calling switch-to-configuration via systemd-run to active a new profile using the Hail update tool. The actual executed script is as follows:
```
#!/nix/store/6vkf83d3hx91as9vv6gmvppyf735iz9h-bash-4.4-p12/bin/bash
# We use systemd-run because the program calling this
# script may be one of the services being updated.
exec -a systemd-run /nix/store/hsq1ib1zl16x8qy4l2qa6y0y12hq3z5r-systemd-234/bin/systemd-run \
  --description "Hail: Activate new configuration" \
  /nix/store/bb0jj83wgqp4xvbiycn0clzqqz3ll4kr-nixos-system-web-ci-17.09pre-git/bin/switch-to-configuration switch
```
Actual output:
<pre>
activating the configuration...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = (unset),
        LC_ALL = (unset),
        LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
setting up /etc...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = (unset),
        LC_ALL = (unset),
        LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
setting up tmpfiles
Too few arguments.
sh: systemctl: command not found
</pre>

The script works if I pass on the PATH and LOCALE_ARCHIVE environment variables:
```
#!/nix/store/6vkf83d3hx91as9vv6gmvppyf735iz9h-bash-4.4-p12/bin/bash
# We use systemd-run because the program calling this
# script may be one of the services being updated.
exec -a systemd-run /nix/store/hsq1ib1zl16x8qy4l2qa6y0y12hq3z5r-systemd-234/bin/systemd-run \
  --description "Hail: Activate new configuration" \
    -E PATH=$PATH \
    -E LOCALE_ARCHIVE=$LOCALE_ARCHIVE \
  /nix/store/bb0jj83wgqp4xvbiycn0clzqqz3ll4kr-nixos-system-web-ci-17.09pre-git/bin/switch-to-configuration switch
```
## Technical details

* System: (NixOS: 17.09pre-git (Hummingbird))
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: nixos-unstable (Commit a0306821fdc62d92ec51995f227273cbdbce2572)
* Sandboxing enabled: no

(Related Hail issue: https://github.com/TaktInc/hail/issues/10 )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28443
