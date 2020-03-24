From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymumble: init at 0.3.1
Date: Tue, 24 Mar 2020 01:11:02 +0000
Message-ID: <83237.rc396849284@nixpkgs.nixlore.dev>
In-Reply-To: <83237.patch.594506761997@nixpkgs.nixlore.dev>
References: <83237@nixpkgs.nixlore.dev> <83237.patch.594506761997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83237#discussion_r396849284
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymumble/default.nix b/pkgs/development/python-modules/pymumble/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  propagatedBuildInputs = [ opuslib protobuf ];
> +
> +  src = fetchFromGitHub {
> +    owner = "azlux";
> +    repo = "pymumble";
> +    rev = "1dd6d6d4df2fdef33202f17e2acf3ba9678a5737";
> +    sha256 = "1r1sch8xrpbzffsb72lhp5xjr3ac3xb599n44vsfmaam3xklz6vz";
> +  };

reorder please
```suggestion
  src = fetchFromGitHub {
    owner = "azlux";
    repo = "pymumble";
    rev = "1dd6d6d4df2fdef33202f17e2acf3ba9678a5737";
    sha256 = "1r1sch8xrpbzffsb72lhp5xjr3ac3xb599n44vsfmaam3xklz6vz";
  };
 
  propagatedBuildInputs = [ opuslib protobuf ];
```
