From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPackages.clippy: init at rust-1.36.0
Date: Fri, 16 Aug 2019 08:35:11 +0000
Message-ID: <66681.c521933116@nixpkgs.nixlore.dev>
In-Reply-To: <66681@nixpkgs.nixlore.dev>
References: <66681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66681#issuecomment-521933116
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> I fixed the @rpath/librustc_driver-ec53b32ba44677b6.dylib issue by depending on rustc.

> Somehow this error came back in a local build so don't merge yet.

The following fixed the problem:

```
  preFixup = stdenv.lib.optionalString stdenv.isDarwin ''
    install_name_tool -add_rpath "${rustc}/lib" $out/bin/clippy-driver
  '';
```

And clippy works on my project. This is now ready for review.
