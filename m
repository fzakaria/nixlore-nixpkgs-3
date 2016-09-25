From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: break into own package
Date: Sun, 25 Sep 2016 09:12:45 +0000
Message-ID: <18935.c249411317@nixpkgs.nixlore.dev>
In-Reply-To: <18935@nixpkgs.nixlore.dev>
References: <18935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18935#issuecomment-249411317
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages that are typically used as a library and therefore should be available to all interpreter versions are supposed to be in `python-packages.nix`. All others should be moved, use `buildPythonApplication`, and be called straight from `all-packages.nix` and not via `python-packages.nix`.
