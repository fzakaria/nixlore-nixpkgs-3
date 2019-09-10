From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cooldict: init at unstable-2019-10-29
Date: Tue, 10 Sep 2019 17:20:39 +0000
Message-ID: <68428.rc322866645@nixpkgs.nixlore.dev>
In-Reply-To: <68428.patch.e4b89d6a4166@nixpkgs.nixlore.dev>
References: <68428@nixpkgs.nixlore.dev> <68428.patch.e4b89d6a4166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68428#discussion_r322866645
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cooldict/default.nix b/pkgs/development/python-modules/cooldict/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  propagatedBuildInputs = [ ana ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "c43c9e0b4ad4e21ec8efae9f10e640c3785ac1a69ed32db9ba7f92cf52a91159";
> +  };
> +
> +  meta = with pkgs.lib; {

```suggestion
  meta = with lib; {
```
