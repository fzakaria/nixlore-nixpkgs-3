From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Tue, 19 Mar 2019 19:59:10 +0000
Message-ID: <57859.rc267071875@nixpkgs.nixlore.dev>
In-Reply-To: <57859.rc266820687@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.rc266820687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r267071875
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -0,0 +1,69 @@
> +{ stdenv, fetchFromGitHub, python27Packages, substituteAll,

Yeah almost forgot that.

We should also add 
```
disabled = ! isPy27;
```

and it will hard fail if someone tries to build it for those interpreter versions.
