From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing service fails to build
Date: Sat, 02 Feb 2019 17:29:35 +0000
Message-ID: <55091.c459983041@nixpkgs.nixlore.dev>
In-Reply-To: <55091@nixpkgs.nixlore.dev>
References: <55091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55091#issuecomment-459983041
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I have actually enabled the user service, if that matters:
```
config.services.syncthing = {
    enabled = true;
    user = "jluttine";
    group = "jluttine";
    dataDir = "/home/jluttine/.syncthing/config";
};
```

EDIT: I get the exact same error messages with and without defining the user/group/dataDir stuff, so I guess it doesn't matter.
