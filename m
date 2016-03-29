From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idea.idea15-ultimate: init at 15.0.5
Date: Tue, 29 Mar 2016 13:02:38 +0000
Message-ID: <14258.c202882045@nixpkgs.nixlore.dev>
In-Reply-To: <14258@nixpkgs.nixlore.dev>
References: <14258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14258#issuecomment-202882045
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add something like:

```
idea15 = (import (fetchFromGitHub {
  owner = "NixOS";
  repo = "nixpkgs-channels";
  rev = "8e359b2e215c959222832a9f9b9edd8951182d34";
  sha256 = "0i1dz4c5h2f3g551c63hals0kz2pb7mj5knaaf40y1v2c8vwv41x";
}){ }).idea.idea-ultimate;
```

to your `packageOverrides` in `.nixpkgs/config.nix` instead.
