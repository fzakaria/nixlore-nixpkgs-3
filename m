From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-outdated: 0.9.1 -> 0.9.5
Date: Sun, 16 Feb 2020 20:26:33 +0000
Message-ID: <80294.rc379930780@nixpkgs.nixlore.dev>
In-Reply-To: <80294.patch.66e5cc0bd2d7@nixpkgs.nixlore.dev>
References: <80294@nixpkgs.nixlore.dev> <80294.patch.66e5cc0bd2d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80294#discussion_r379930780
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-outdated/default.nix b/pkgs/tools/package-management/cargo-outdated/default.nix
> @@ -2,20 +2,19 @@
> [...]
>      owner = "kbknapp";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "02gsarwm4gjkr9m4sfbjwp37xmqhch8qpyy027bxqkg8iyipxm69";
> +    # This is the git commit that produced 0.9.5, according to crates.io, but
> +    # the tag is missing in git. See here for details:
> +    # https://github.com/kbknapp/cargo-outdated/issues/206
> +    rev = "7685da3265749bb7ae2b436a132f51d19b409bff";

To verify in the absense of https://github.com/kbknapp/cargo-outdated/issues/206, 

```
$ wget https://crates.io/api/v1/crates/cargo-outdated/0.9.5/download
$ tar -xzf download
$ cat cargo-outdated-0.9.5/.cargo_vcs_info.json
{
  "git": {
    "sha1": "7685da3265749bb7ae2b436a132f51d19b409bff"
  }
}
```
