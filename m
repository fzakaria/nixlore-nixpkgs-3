From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cloudflare not supported by ddclient configuration
Date: Sun, 18 Jun 2017 09:40:00 +0000
Message-ID: <26691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26691
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ddclient has support for Cloudflare but the current configuration in nixpkgs doesn't enable it. First, ddclient definition should add `perlPackages.JSONAny` to `buildInputs`. Second, Cloudflare uses `zone` argument and I'm wondering if that could be supported nicely in nixpkgs too.

### Steps to reproduce

#### Missing build inputs

Add this to `configuration.nix` and put some proper values to `domain`, `username` and `password`:
```
services.ddclient = {
  enable = true;
  domain = "mydomain.com";
  server = "www.cloudflare.com";
  username = "my@email.com";
  password = "myapikey";
  protocol = "cloudflare";
};
```
This will result in the following error for `ddclient.service`:
```
ddclient[4274]: FATAL:    Error loading the Perl module JSON::Any needed for cloudflare update.
```
This can be fixed by adding `perlPackages.JSONAny` to `buildInputs` of `ddclient`.

#### Missing zone in configuration

Now, one will get the following error:
```
ddclient[8074]: WARNING:  skipping host: mydomain.com: 'zone=' is an invalid fully qualified host name.
```
That is, one would need to add `zone=mydomain.com` in the ddclient configuration. This can be done with `extraConfig="zone=mydomain.com"`. However, each different high-level domain uses a different zone, so basically one will end up with using `extraConfig` for all zones and domains to get it working:
```
domain="";
extraConfig=''
zone=mydomain1.com
mydomain1.com
zone=mydomain2.com
mydomain2.com
```
I don't see any easy way to have "nicer" support for this in nixpkgs. If you have any ideas, please comment.

But at least the build inputs should be fixed, right?

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
# nixos-version
17.09.git.34e35df (Hummingbird)
```
* Nix version: (run `nix-env --version`)
```
# nix-env --version
nix-env (Nix) 1.11.9
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09.git.34e35df896M"
```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
# grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = true
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26691
