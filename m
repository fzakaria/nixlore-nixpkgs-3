From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.venvShellHook: init
Date: Tue, 14 Jan 2020 17:48:06 +0000
Message-ID: <77644.r342721165@nixpkgs.nixlore.dev>
In-Reply-To: <77644@nixpkgs.nixlore.dev>
References: <77644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77644#pullrequestreview-342721165
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

other than @d-goldin suggestions, LGTM

was able to create a venv with just:
```
with import ./. {};

mkShell rec {
  name = "tmp";
  venvDir = "./venv";
  buildInputs = [
    python3Packages.venvShellHook
  ];
}
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
