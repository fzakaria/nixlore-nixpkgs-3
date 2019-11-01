From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `yed` fails on 19.09 on some platforms
Date: Fri, 01 Nov 2019 15:04:16 +0000
Message-ID: <72431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72431
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
unpacking source archive /build/yEd-3.19.zip
[/build/yEd-3.19.zip]
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/yEd-3.19.zip or
        /build/yEd-3.19.zip.zip, and cannot find /build/yEd-3.19.zip.ZIP, period.
do not know how to unpack source archive /build/yEd-3.19.zip
```

To (maybe) reproduce, install `yed` using the stable 19.09 channel. Strangely, I have two machines which have the same Nix `configuration.nix` modulo some minimal hardware-generated and device-specific configuration. This only fails on one of them.

**Metadata**
> Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
`error: attribute 'nixpkgs' in selection path 'nixpkgs.nix-info' not found`

Weird, what's that about?

`sudo nix-store --verify --check-contents` terminates with no issues.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72431
