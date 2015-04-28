From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Updated smartgithg to version `6.5.7`.
Date: Tue, 28 Apr 2015 11:09:27 +0000
Message-ID: <7595.c97021852@nixpkgs.nixlore.dev>
In-Reply-To: <7595@nixpkgs.nixlore.dev>
References: <7595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7595#issuecomment-97021852
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we do something like with virtualbox guest additions:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/virtualbox/default.nix#L39

which fail the build with a message:

```
 message = ''
In order to use the extension pack, you need to comply with the VirtualBox Personal Use
and Evaluation License (PUEL) by downloading the related binaries from:
https://www.virtualbox.org/wiki/Downloads
Once you have downloaded the file, please use the following command and re-run the
installation:
nix-prefetch-url file://${name}
'';
```

requiring manual intervention (url prefetch) by the user.
