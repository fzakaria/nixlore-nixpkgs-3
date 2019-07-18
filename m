From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python fix 9 broken packages
Date: Thu, 18 Jul 2019 17:32:03 +0000
Message-ID: <65023.c512913188@nixpkgs.nixlore.dev>
In-Reply-To: <65023@nixpkgs.nixlore.dev>
References: <65023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65023#issuecomment-512913188
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like your jsonschema bump to the next major version is what broke most things.

The most proper (but pain-in-the-***) fix I can think of, would be to pin pythonPackages.jsonschema_2 and go to each package that still requires it and amend them.

```
Collecting jsonschema~=2.6 (from cfn-lint==0.19.1)
  ERROR: Could not find a version that satisfies the requirement jsonschema~=2.6 (from cfn-lint==0.19.1) (from versions: none)
ERROR: No matching distribution found for jsonschema~=2.6 (from cfn-lint==0.19.1)
builder for '/nix/store/aav481gj38kdy5qj5rzm2qrjx7gsvlsk-python3.7-cfn-lint-0.19.1.drv' failed with exit code 1
cannot build derivation '/nix/store/v1rdmnwwf1q04jggbp1r53nrb182y13h-python3.7-moto-1.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w7vfwa40gj71apdvniavxs0gah1927ia-python3.7-buildbot-2.3.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w7vfwa40gj71apdvniavxs0gah1927ia-python3.7-buildbot-2.3.1.drv' failed
```

@FRidh will probably have better opinions on how to go about this.
