From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: psc-package fails to install on unstable
Date: Tue, 20 Mar 2018 00:06:36 +0000
Message-ID: <37374.c374427405@nixpkgs.nixlore.dev>
In-Reply-To: <37374@nixpkgs.nixlore.dev>
References: <37374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37374#issuecomment-374427405
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue in [psc-package](https://github.com/purescript/psc-package/pull/79), and [fixed in its master branch](https://github.com/purescript/psc-package/commit/cda2f0521c9d070d84d1a634454cc9b0aa05247f). You can use the following workaround meanwhile:
```nix
(psc-package.overrideAttrs (oldAttrs: {
  patches = [ (fetchpatch {
    url="https://github.com/purescript/psc-package/pull/79.patch";
    sha256="1ghlvp8bbaqfkca6j591smwbfjmn6yzib0khwbf9msfkzlcfcm9j";
  })];
}))
```
