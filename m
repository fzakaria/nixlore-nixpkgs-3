From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Do not use appendToName in all-packages.nix
Date: Wed, 11 Sep 2019 19:34:31 +0000
Message-ID: <68519.c530532297@nixpkgs.nixlore.dev>
In-Reply-To: <68519@nixpkgs.nixlore.dev>
References: <68519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68519#issuecomment-530532297
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  /* Like `setName', but takes the previous name as an argument.

     Example:
       updateName (oldName: oldName + "-experimental") somePkg
  */
  updateName = updater: drv: drv // {name = updater (drv.name);};


  /* Append a suffix to the name of a package (before the version
     part). */
  appendToName = suffix: updateName (name:
    let x = builtins.parseDrvName name; in "${x.name}-${suffix}-${x.version}");
```
If you want to ensure it is kept it needs to be part of the derivation, which means it triggers a rebuild  (which I think is typically fine for the use case).
