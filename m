From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSL certificate issues on unstable/19.09
Date: Mon, 11 Mar 2019 23:30:13 +0000
Message-ID: <57467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57467
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since updating to nixos-unstable 19.09 (commit 5d3fd3674a66c5b1ada63e2eace140519849c967), I can no longer use `nixos-rebuild` to update my system, or `nix-channel` to switch to the 19.03 branch.

The errors are all the same:

```
$ nix-channel --update
unable to download 'https://nixos.org/channels/nixos-19.03': Problem with the SSL CA cert (path? access rights?) (77)
```

Curl itself emits that same error when fetching the channel tarball manually.

I've tried all permutations of the `NIX_SSL_CERT_FILE`, `SSL_CERT_FILE`, and `CURL_CA_BUNDLE` environment variables with both `/etc/ssl/certs/ca-bundle.crt` and `/etc/ssl/certs/ca-certificate.crt`.

I've tried setting these for the command invocation via bash, through exporting, and through `systemctl set-environment`.

Please let me know if I can provide more information.

### Steps to reproduce

- `nix-channel --add https://nixos.org/channels/nixos-unstable nixos`
- `nixos-rebuild switch --upgrade`

## Technical details

I cannot run `nix-info` as `nix-channel --update` deletes the channel if the update fails, so I no longer have channels on NIX_PATH.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57467
