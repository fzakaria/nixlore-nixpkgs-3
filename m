From: "wildwestrom" <wildwestrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 20 Aug 2024 05:55:26 +0000
Message-ID: <67576.c2298024333@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2298024333
X-GitHub-Login: wildwestrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something must have changed recently, but one of the tests fails to pass when building.

```console
nix-build https://github.com/jtojnar/nixpkgs/archive/gimp-meson.tar.gz -A gimp
# or
nix run "github:jtojnar/nixpkgs/gimp-meson#gimp"
```

```
Summary of Failures:

 9/10 gimp:app / save-and-export                         FAIL             7.23s   (exit status 139 or signal 11 SIGSEGV)

Ok:                 7
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            2
Timeout:            0

Full log written to /build/gimp-dev-ad7a2e53eb72ef471566fa2d0ce9faeec929fbcf/build/meson-logs/testlog.txt
error: builder for '/nix/store/rz2qammxp0lvlm9yf9ap4j27pf8354jb-gimp-2.99.14-unstable-2023-03-17.drv' failed with exit code 1;
       last 10 log lines:
       >  9/10 gimp:app / save-and-export                         FAIL             7.23s   (exit status 139 or signal 11 SIGSEGV)
       >
       > Ok:                 7
       > Expected Fail:      0
       > Fail:               1
       > Unexpected Pass:    0
       > Skipped:            2
       > Timeout:            0
       >
       > Full log written to /build/gimp-dev-ad7a2e53eb72ef471566fa2d0ce9faeec929fbcf/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/rz2qammxp0lvlm9yf9ap4j27pf8354jb-gimp-2.99.14-unstable-2023-03-17.drv'.
```

Shall I upload a more complete log?
