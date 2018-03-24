From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] procps-ng: updated project location
Date: Sat, 24 Mar 2018 13:32:07 +0000
Message-ID: <37731.rc176909351@nixpkgs.nixlore.dev>
In-Reply-To: <37731.patch.59a9165b9dff@nixpkgs.nixlore.dev>
References: <37731@nixpkgs.nixlore.dev> <37731.patch.59a9165b9dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37731#discussion_r176909351
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
> @@ -1,15 +1,25 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/procps-ng/procps-ng-${version}.tar.xz";
> -    sha256 = "1m57w6jmry84njd5sgk5afycbglql0al80grx027kwqqcfw5mmkf";
> +  src = fetchFromGitLab {
> +    owner ="procps-ng";
> +    repo = "procps";
> +    # should be tag v3.3.12, but the sha is immutable of course, which is desirable
> +    rev = "e0784ddaed30d095bb1d9a8ad6b5a23d10a212c4";

I'd still use
```
rev = "v${version}";
```

Git tags are meant not to be moved; we check the hash of the output anyway.  It will also be less error-prone on updates.
