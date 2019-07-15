From: "simon-weber" <simon-weber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: newly-enabled tests all fail
Date: Mon, 15 Jul 2019 22:55:22 +0000
Message-ID: <64416.c511599552@nixpkgs.nixlore.dev>
In-Reply-To: <64416@nixpkgs.nixlore.dev>
References: <64416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64416#issuecomment-511599552
X-GitHub-Login: simon-weber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it's helpful for anyone else, here's an example overlay to disable the tests temporarily (in nixops):
```
nixpkgs.overlays = [ (self: super: {
   duplicity = super.duplicity.overrideAttrs (oldAttrs: {
     doCheck = false;
     doInstallCheck = false;
   });
})];
```

It took me a bit to figure out I needed to override more than just `doCheck`.
