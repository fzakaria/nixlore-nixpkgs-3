From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Feature/git annex remote google
Date: Tue, 18 Sep 2018 07:47:07 +0000
Message-ID: <46554.rc218328685@nixpkgs.nixlore.dev>
In-Reply-To: <46554.patch.456d8767ecad@nixpkgs.nixlore.dev>
References: <46554@nixpkgs.nixlore.dev> <46554.patch.456d8767ecad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46554#discussion_r218328685
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix b/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "git-annex-remote-googledrive";
> +  version = "0.11.1";
> +
> +  src = python3.pkgs.fetchPypi {
> +    inherit pname version;
> +    sha256 = "1vaycxmxhx8g797nzrnkmz5vbmjy4x7x3b7a2xb7yz6grgcxqgld";
> +  };

By convention we also add a 

```
# no tests
doCheck = false;
```

remark if a python package comes without tests.
