From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-babel: 0.12.2 -> 1.0.0
Date: Wed, 25 Mar 2020 14:42:21 +0000
Message-ID: <83314.c603878688@nixpkgs.nixlore.dev>
In-Reply-To: <83314@nixpkgs.nixlore.dev>
References: <83314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83314#issuecomment-603878688
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I don't see it anymore either. Maybe it was fixed by some other change in master, or maybe I somehow got it confused with `flask-appbuilder`.

I'm the maintainer of sage, if you upload the log as a github gist or something I might be able to help.

Edit: If you want to look into it yourself, note that you can run individual tests with

```
nix-build -E 'with (import ./. {}); sage.tests.override { files = ["src/sage/path/to/some/test"]; }'
```

Which speeds up debugging a lot.
