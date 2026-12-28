From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyremctl: rename from remctl
Date: Mon, 28 Dec 2026 09:52:47 +0000
Message-ID: <608362.rc5072533432@nixpkgs.nixlore.dev>
In-Reply-To: <608362.rc5072141321@nixpkgs.nixlore.dev>
References: <608362@nixpkgs.nixlore.dev> <608362.rc5072141321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608362#discussion_r5072533432
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyremctl/default.nix b/pkgs/development/python-modules/pyremctl/default.nix

No idea how much it would take to get it running, so let skip it then, you might want to set as-is:

```suggestion
  pythonImportsCheck = [ "remctl" ];
  
  doCheck = false; # requires Kerberos KDC running
```
