From: "xificurC" <xificurC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-channel fails for URLs that have no relative part
Date: Tue, 06 Jun 2017 11:50:03 +0000
Message-ID: <26422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26422
X-GitHub-Login: xificurC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Any channel that doesn't have a relative URL path makes the nix-channel perl script spit out a couple of errors, then crash.

### Steps to reproduce
```bash
docker run --name fake-channel -d -p 8888:80 nginx
# or a nix-serve equivalent
# or python -m SimpleHTTPServer
# you don't need to serve any actual content
# so no need to conform for channel format for this error
nix-channel --add http://localhost:8888 fake-channel
nix-channel --update
```
Resulting crash:
```
$ nix-channel --update                               
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixpkgs/nixpkgs-17.09pre108299.ec9a23332f/nixexprs.tar.xz’...
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixpkgs/nixpkgs-17.09pre108299.ec9a23332f/nixexprs.tar.xz’... [2767/8656 KiB, 2765.4 KiB/s]
curl: Remote file name has no length!
curl: try 'curl --help' for more information
Use of uninitialized value $url in scalar chomp at ~/.nix-profile/bin/nix-channel line 108.
Use of uninitialized value $url in concatenation (.) or string at ~/.nix-profile/bin/nix-channel line 109.
~/.nix-profile/bin/nix-channel: unable to check ‘’
```
## Technical details
```
$ lsb_release -a    
No LSB modules are available.
Distributor ID:	Ubuntu
Description:	Ubuntu 16.04.2 LTS
Release:	16.04
Codename:	xenial
```
```
$ nix-env --version              
nix-env (Nix) 1.11.9
```
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion        
"17.09pre108299.ec9a23332f"
```
```
$ grep build-use-sandbox /etc/nix/nix.conf
grep: /etc/nix/nix.conf: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26422
