From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: s3cmd: module python-magic is not available
Date: Wed, 02 Mar 2016 12:18:17 +0000
Message-ID: <13612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13612
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When uploading with s3cmd:

```
WARNING: Module python-magic is not available. Guessing MIME types based on file extensions.
```

[s3cmd](https://github.com/NixOS/nixpkgs/blob/40ca841c5c0b264a0d1a1ffc2f912e17e30f9caa/pkgs/tools/networking/s3cmd/default.nix) has 

``` nix
{
propagatedBuildInputs = with pythonPackages; [ python_magic dateutil ];
}
```

But is seems pointless at all.

Should a wrapper be used?

``` nix
{
    buildInputs = with pythonPackages; [ python_magic dateutil wrapPython ];
    # ^^ is this enough?
    pythonPath = with pythonPackages; [ python_magic ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13612
