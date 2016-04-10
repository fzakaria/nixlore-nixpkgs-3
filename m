From: "cmpitg" <cmpitg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix 1.11.2 - nix-channel fails to update due to nix-prefetch-url 'Problem with the SSL CA cert'
Date: Sun, 10 Apr 2016 08:32:01 +0000
Message-ID: <14567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14567
X-GitHub-Login: cmpitg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nix 1.11.2 - `nix-channel --update` failed as `nix-prefetch-url` reported 'Problem with the SSL CA cert'.
### Steps to reproduce
- Upgrading Nix 1.10 to 1.11.2 from source (`./configure && make && sudo make install`).
- Running `nix-channel --update` failed with the following message:
  
  ```
  ✗ nix-channel --update
  downloading Nix expressions from ‘https://nixos.org/releases/nixpkgs/nixpkgs-16.09pre80183.551296a//nixexprs.tar.xz’...
  downloading ‘https://nixos.org/releases/nixpkgs/nixpkgs-16.09pre80183.551296a//nixexprs.tar.xz’... [0/0 KiB, 0.0 KiB/s]
  error: unable to download ‘https://nixos.org/releases/nixpkgs/nixpkgs-16.09pre80183.551296a//nixexprs.tar.xz’: Problem with the SSL CA cert (path? access rights?) (77)
  cannot fetch ‘https://nixos.org/releases/nixpkgs/nixpkgs-16.09pre80183.551296a//nixexprs.tar.xz’
  ```
- Looking at `nix-channel` script, I found the failing line:
  
  ```
            (my $hash, $path) = `PRINT_PATH=1 QUIET=1 $Nix::Config::binDir/nix-prefetch-url '$fullURL'`;
  ```
  
  ```
  ✗ nix-prefetch-url https://nixos.org/releases/nixpkgs/nixpkgs-16.09pre80183.551296a//nixexprs.tar.xz
  downloading ‘https://nixos.org/releases/nixpkgs/nixpkgs-16.09pre80183.551296a//nixexprs.tar.xz’... [0/0 KiB, 0.0 KiB/s]
  error: unable to download ‘https://nixos.org/releases/nixpkgs/nixpkgs-16.09pre80183.551296a//nixexprs.tar.xz’: Problem with the SSL CA cert (path? access rights?) (77)
  ```
  
  Yup, that's the one.
- At first, I thought somehow `nix-prefetch-url` couldn't find the CA Certificates bundle.  I tried setting the paths manually with environment variables.  Didn't work:
  
  ```
  export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
  export CURL_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt
  # Just to be sure
  export GIT_SSL_CAINFO=/etc/ssl/certs/ca-certificates.crt
  ```
- According to some previous issues, installing `cacert` might solve the problem.  As `cacert` package doesn't exist anymore, I installed `nss-cacert`, thus having the `${HOME}/.nix-profile/etc/ssl/certs/ca-bundle.crt`.  Pointing the above 3 environment variables to `${HOME}/.nix-profile/etc/ssl/certs/ca-bundle.crt` didn't work either.
## Technical details
- System: Debian 9 (Stretch/testing)
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `error: file ‘nixpkgs’ was not found in the Nix search path (add it using $NIX_PATH or -I)`
- Channel (from `${HOME}/.nix-channels):`https://nixos.org/channels/nixpkgs-unstable nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14567
