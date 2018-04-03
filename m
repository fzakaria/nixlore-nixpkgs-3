From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use URL with query parameters in NIX_PATH
Date: Tue, 03 Apr 2018 13:02:39 +0000
Message-ID: <38388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38388
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems like whatever come after the last `/` in URLs is used for the filename when downloading nixpkgs urls.
When the url contains multiple query parameters, this does not work.

### Steps to reproduce
```
nix-shell -p bash -I nixpkgs="https://github.com/NixOS/nixpkgs-channels/archive/8a3eea054838b55aca962c3fbde9c83c102b8bf2.tar.gz?bar=foo&foo=bar"
```
fails with
```
error: invalid character '&' in name '8a3eea054838b55aca962c3fbde9c83c102b8bf2.tar.gz?bar=foo&foo=bar'
```

## Technical details

Either a deterministically valid filename or the `Content-Disposition` header provided by the server should be used. Eg.:
```
Content-Disposition: attachment; filename=nixpkgs-channels-8a3eea054838b55aca962c3fbde9c83c102b8bf2.tar.gz
```

This is a real issue for us, as we use bitbucket which requires query parameters in download urls.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38388
