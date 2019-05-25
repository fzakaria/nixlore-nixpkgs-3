From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 0.14.2 -> 0.16.1
Date: Sat, 25 May 2019 12:30:48 +0000
Message-ID: <62011.rc287561470@nixpkgs.nixlore.dev>
In-Reply-To: <62011.rc287559723@nixpkgs.nixlore.dev>
References: <62011@nixpkgs.nixlore.dev> <62011.rc287559723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62011#discussion_r287561470
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serverlessrepo/default.nix b/pkgs/development/python-modules/serverlessrepo/default.nix
> @@ -1,13 +1,24 @@
> [...]
> -, mock
> +, python
>  }:
>  
> +let
> +  py = python.override {
> +    packageOverrides = self: super: {
> +      pyyaml = super.pyyaml.overridePythonAttrs (oldAttrs: rec {

Ouch, I actually knew about this, but totally missed that the change is done to a library, sorry! :/

@dhl do you need assistance to fix that?
