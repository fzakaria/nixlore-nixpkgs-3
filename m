From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dqlite: 0.2.6 -> 1.0.0
Date: Tue, 03 Sep 2019 07:18:20 +0000
Message-ID: <67955.rc320121731@nixpkgs.nixlore.dev>
In-Reply-To: <67955.patch.244dee3b4490@nixpkgs.nixlore.dev>
References: <67955@nixpkgs.nixlore.dev> <67955.patch.244dee3b4490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67955#discussion_r320121731
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libco/default.nix b/pkgs/development/libraries/libco/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "canonical";
> +    repo = pname;
> +    rev = "b8b70b0cf5d6c6521174001133bb4fde6cce761a";
> +    sha256 = "0wf6lhk72iq37h32s8sf373z45cls86rk66dsnq0d130s3clx93q";
> +  };
> +
> +  makeFlags = [
> +    "PREFIX=\"$(out)\""

```suggestion
    "PREFIX=${placeholder "out"}"
```
