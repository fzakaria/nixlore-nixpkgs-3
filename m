From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Py3 adb shell
Date: Mon, 23 Dec 2019 16:32:39 +0000
Message-ID: <76260.rc360939680@nixpkgs.nixlore.dev>
In-Reply-To: <76260.patch.084bfa52f9c3@nixpkgs.nixlore.dev>
References: <76260@nixpkgs.nixlore.dev> <76260.patch.084bfa52f9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76260#discussion_r360939680
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -935,7 +935,7 @@ in {
>  
>    proglog = callPackage ../development/python-modules/proglog { };
>  
> -  pure-python-adb-homeassistant = callPackage ../development/python-modules/pure-python-adb-homeassistant { };
> +  pure-python-adb = callPackage ../development/python-modules/pure-python-adb { };

this is a a breaking change, another option would be 
```suggestion
  pure-python-adb-homeassistant = callPackage ../development/python-modules/pure-python-adb { };
  
  pure-python-adb = self.pure-python-adb-homeassistant;
```
