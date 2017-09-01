From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awsebcli: init at 3.10.5
Date: Fri, 01 Sep 2017 05:39:59 +0000
Message-ID: <28428.rc136502422@nixpkgs.nixlore.dev>
In-Reply-To: <28428.patch.2ba4bc70fc36@nixpkgs.nixlore.dev>
References: <28428@nixpkgs.nixlore.dev> <28428.patch.2ba4bc70fc36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28428#discussion_r136502422
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  version = "3.10.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1g53z2flhp3navdf8lw6rgh99akf3k0ng1zkkqswvh66zswkxnwn";
> +  };
> +
> +  buildInputs = with localPythonPackageSet.pkgs; [

these are likely inputs needed only for testing. The `buildPython*` functions supports `checkInputs`.
