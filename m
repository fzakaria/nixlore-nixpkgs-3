From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #78615 from msteen/bitwarden_rs
Date: Tue, 28 Jan 2020 15:54:25 +0000
Message-ID: <78615.rc371890473@nixpkgs.nixlore.dev>
In-Reply-To: <78615.patch.44dff8921599@nixpkgs.nixlore.dev>
References: <78615@nixpkgs.nixlore.dev> <78615.patch.44dff8921599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78615#discussion_r371890473
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -791,6 +791,9 @@ in
>    bitwarden_rs = callPackage ../tools/security/bitwarden_rs {
>      inherit (darwin.apple_sdk.frameworks) Security CoreServices;
>    };
> +  bitwarden_rs-sqlite = bitwarden_rs.override { dbBackend = "sqlite"; };

This makes it a bit easier to read:

```suggestion
  bitwarden_rs-sqlite = bitwarden_rs;
```
