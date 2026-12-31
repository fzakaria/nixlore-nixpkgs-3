From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: skip the python metadata check for the variant pnames
Date: Thu, 31 Dec 2026 13:59:44 +0000
Message-ID: <609177.rc5109735991@nixpkgs.nixlore.dev>
In-Reply-To: <609177.patch.5eed9976cfcc@nixpkgs.nixlore.dev>
References: <609177@nixpkgs.nixlore.dev> <609177.patch.5eed9976cfcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609177#discussion_r5109735991
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
> @@ -50,6 +50,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    version = "4.7.1";
>    pyproject = true;
>  
> +  # the Python distribution is called quodlibet, only the derivation pname carries the variant suffix

Not blocking: This comment is factually correct, but it's not immediately obvious why it's relevant if you don't already know how the metadata check works. That also means that, if the metadata check changes in future so that it doesn't check against the derivation pname, or checks in a different way, this comment would be even more confusing.

```suggestion
  # The Python metadata check verifies the package metadata against the pname in the derivation, and will therefore fail if the pname has been extended with a tag.
```
