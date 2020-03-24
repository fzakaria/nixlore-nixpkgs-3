From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 12:09:06 +0000
Message-ID: <83234.c603201988@nixpkgs.nixlore.dev>
In-Reply-To: <83234@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#issuecomment-603201988
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> only QuartusLiteSetup doesn't have the correct hash. Does the original file have an md5 hash of 068DECCE4E35984AB8B49410FD47405B ? This is what mine has, and what is listed on Intel's download page (for me at least).

You were right, my Quartus .run file had a wrong md5 hash as well. Do you think it might be possible to put this as an extra advice (check the md5 hash to correspond to the one on the [website](https://fpgasoftware.intel.com/19.1/?edition=lite&platform=linux))? I mean, change this error message:

```
***
Unfortunately, we cannot download file QuartusLiteSetup-19.1.0.670-linux.run automatically.
Please go to https://fpgasoftware.intel.com/19.1/?edition=lite&platform=linux to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 QuartusLiteSetup-19.1.0.670-linux.run
or
  nix-prefetch-url --type sha256 file:///path/to/QuartusLiteSetup-19.1.0.670-linux.run

***
```

To, perhaps:

```
***
Unfortunately, we cannot download file QuartusLiteSetup-19.1.0.670-linux.run automatically.
Please go to https://fpgasoftware.intel.com/19.1/?edition=lite&platform=linux to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 QuartusLiteSetup-19.1.0.670-linux.run
or
  nix-prefetch-url --type sha256 file:///path/to/QuartusLiteSetup-19.1.0.670-linux.run

If this doesn't work please check that you download the files from the "Individual Files" tab.
You can also verify that the upstream md5 hashes correspond the files you downloaded.
Use the command `md5sum` to check this.
***
```
