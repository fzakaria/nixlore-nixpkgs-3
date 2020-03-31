From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.wolframclient: init at 1.1.2
Date: Tue, 31 Mar 2020 20:06:28 +0000
Message-ID: <83892.rc401181717@nixpkgs.nixlore.dev>
In-Reply-To: <83892.patch.29cb06995d20@nixpkgs.nixlore.dev>
References: <83892@nixpkgs.nixlore.dev> <83892.patch.29cb06995d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83892#discussion_r401181717
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wolframclient/default.nix b/pkgs/development/python-modules/wolframclient/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "1.1.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0vhgmr9i6qa98qv8sn7ph35m2gayjyif6d2q0sjbfdgihsh0ly8f";
> +  };
> +
> +  buildInputs = [

python packages should be in propagatedBuildInputs
```suggestion
  propagatedBuildInputs = [
```
