From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.myfitnesspal: init at 1.13.3
Date: Sun, 07 Jul 2019 21:34:52 +0000
Message-ID: <64422.rc300886444@nixpkgs.nixlore.dev>
In-Reply-To: <64422.patch.b0fd85501529@nixpkgs.nixlore.dev>
References: <64422@nixpkgs.nixlore.dev> <64422.patch.b0fd85501529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64422#discussion_r300886444
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myfitnesspal/default.nix b/pkgs/development/python-modules/myfitnesspal/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sed -i 's/keyring>=.*/keyring/' requirements.txt
> +    sed -i 's/keyrings.alt>=.*/keyrings.alt/' requirements.txt
> +  '';
> +
> +  checkInputs = [ mock nose ];
> +  propagatedBuildInputs = [ blessed keyring keyrings-alt lxml measurement python-dateutil requests six ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
