From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-mfa: init at v0.0.12
Date: Sun, 23 Feb 2020 02:39:49 +0000
Message-ID: <80686.rc382958495@nixpkgs.nixlore.dev>
In-Reply-To: <80686.patch.1657fed0c8cf@nixpkgs.nixlore.dev>
References: <80686@nixpkgs.nixlore.dev> <80686.patch.1657fed0c8cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80686#discussion_r382958495
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aws-mfa/default.nix b/pkgs/tools/security/aws-mfa/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    inherit version format;
> +    pname  = "aws_mfa";
> +    sha256 = "aef772e38734f1a50e618a2b19a8a69e5f0ced9cbeaf3be5132e9e1ba04fa294";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ boto3 ];
> +
> +  meta = {

```suggestion
  meta = with lib; {
```
