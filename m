From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add tootstream
Date: Thu, 28 May 2020 22:07:34 +0000
Message-ID: <65187.rc432151344@nixpkgs.nixlore.dev>
In-Reply-To: <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
References: <65187@nixpkgs.nixlore.dev> <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65187#discussion_r432151344
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mastodonpy/default.nix b/pkgs/development/python-modules/mastodonpy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  checkPhase = ''
> +    rm pytest.ini
> +    py.test
> +  '';
> +
> +  doCheck = false; # fails with "py.test: error: unrecognized arguments: --cov=mastodon"
> +
> +  meta = {

```suggestion
  meta = with lib; {
```
