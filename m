From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.measurement: now python3 only
Date: Sat, 09 Nov 2019 18:19:36 +0000
Message-ID: <73122.rc344455816@nixpkgs.nixlore.dev>
In-Reply-To: <73122@nixpkgs.nixlore.dev>
References: <73122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73122#discussion_r344455816
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myfitnesspal/default.nix b/pkgs/development/python-modules/myfitnesspal/default.nix
> @@ -20,6 +20,8 @@ buildPythonPackage rec {
>    checkInputs = [ mock nose ];
>    propagatedBuildInputs = [ blessed keyring keyrings-alt lxml measurement python-dateutil requests six ];
>  
> +  disabled = !isPy3k;

please move below version
```
  pname ..
  version ..
  disabled ...
```
