From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ptvsd: init at 4.3.2
Date: Tue, 19 May 2020 01:13:20 +0000
Message-ID: <88005.rc426974694@nixpkgs.nixlore.dev>
In-Reply-To: <88005.patch.800cbee8aa89@nixpkgs.nixlore.dev>
References: <88005@nixpkgs.nixlore.dev> <88005.patch.800cbee8aa89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88005#discussion_r426974694
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ptvsd/default.nix b/pkgs/development/python-modules/ptvsd/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "4.3.2";
> +
> +  format = "wheel";
> +
> +  src = fetchPypi {
> +    inherit pname version format;
> +    sha256 = "459137736068bb02515040b2ed2738169cb30d69a38e0fd5dffcba255f41e68d";
> +  };

wheel is less preferable to source, there's a zip download
```suggestion
  src = fetchPypi {
    inherit pname version;
    extension = "zip";
    sha256 = "459137736068bb02515040b2ed2738169cb30d69a38e0fd5dffcba255f41e68d";
  };
```
