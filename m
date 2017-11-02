From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goDeps: support fetchFromGitHub to fetch Go libs
Date: Thu, 02 Nov 2017 07:08:37 +0000
Message-ID: <19311.c341335482@nixpkgs.nixlore.dev>
In-Reply-To: <19311@nixpkgs.nixlore.dev>
References: <19311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19311#issuecomment-341335482
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike `fetchzip`, `fetchFromGitHub` used to provide meaningful names in the nix store. (`fetchzip` used to save `/nix/store/{hash}-{version}` while `fetchFromGitHub` used to save `{hash}-{name}-{version}-src`.) This feature was deleted in https://github.com/NixOS/nixpkgs/commit/c3255fe8ec326d2c8fe9462d49ed83aa64d3e68f#commitcomment-25286020 and now, indeed, `fetchzip` is a real alternative to `fetchFromGitHub`. We should add `fetch.type = "zip"` as an option [1]. Yet the complete deletion of source names [seems excessive](https://github.com/NixOS/nixpkgs/pull/31004#issuecomment-341053183) and may be restricted in the future, so I don't think that we should prefer `fetchzip` to `fetchFromGitHub` in `go2nix`.

[1] `deps.nix` could be made more along [these lines](https://github.com/NixOS/nixpkgs/pull/19540#discussion_r83410485), simple and concise if we generate e.g.

```nix
{ fetch }: [
  {
    goPackagePath = "github.com/Masterminds/vcs";
    src = fetch.github "Masterminds" "vcs" "v1.12.0" "09rdq8k2smwgy6wdslddcq13wg3lzd4amzpy0f8kd0hlxxvas89c" { };
  }
  {
    goPackagePath = "github.com/jawher/mow.cli";
    src = fetch.zip "https://github.com/jawher/mow.cli/archive/v1.0.3.zip" "1a8hnh2k3vc3prjhnz4rjbiwhqq6r3mi18h9cdb6fc6s6yzjc19j" { };
  }
]
```

because go2nix is generating fetchers with a fixed number of arguments, or even

```nix
{ fetch }: {
  "github.com/Masterminds/vcs" = fetch.github "Masterminds" "vcs" "v1.12.0" "09rdq8k2smwgy6wdslddcq13wg3lzd4amzpy0f8kd0hlxxvas89c" { };
  "github.com/jawher/mow.cli" = fetch.zip "https://github.com/jawher/mow.cli/archive/v1.0.3.zip" "1a8hnh2k3vc3prjhnz4rjbiwhqq6r3mi18h9cdb6fc6s6yzjc19j" { };
}
```

if you don't expect the need for additional attributes.
