From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mavproxy: init at 1.8.17
Date: Sat, 14 Dec 2019 06:22:30 +0000
Message-ID: <75640.rc357899998@nixpkgs.nixlore.dev>
In-Reply-To: <75640.patch.e961130eed09@nixpkgs.nixlore.dev>
References: <75640@nixpkgs.nixlore.dev> <75640.patch.e961130eed09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75640#discussion_r357899998
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mavproxy/default.nix b/pkgs/applications/science/robotics/mavproxy/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.8.17";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "193hjilsmbljbgj7v6icy3b4hzm14l0z6v05v7ycx6larij5xj2r";
> +  };
> +
> +  propagatedBuildInputs = [ matplotlib numpy pymavlink pyserial setuptools

please do a package per-line if it's this long
```suggestion
  propagatedBuildInputs = [ 
    matplotlib 
    numpy 
    pymavlink
     pyserial 
     setuptools
```
