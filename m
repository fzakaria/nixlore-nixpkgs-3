From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.3.8 -> 1.3.9
Date: Fri, 07 Dec 2018 16:28:00 +0000
Message-ID: <51610.rc239867126@nixpkgs.nixlore.dev>
In-Reply-To: <51610.rc239862672@nixpkgs.nixlore.dev>
References: <51610@nixpkgs.nixlore.dev> <51610.rc239862672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51610#discussion_r239867126
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -1,91 +1,62 @@
> [...]
> -          sha256 = "71376192671f0ad1690b2a7427d39a29b1df994c8469a9b46b03ed7e28c0172c";
> +          inherit version sha256;
>          };
>        });
>      };
> +
> +  py = python2.override {
> +    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) ([

In case `mkOverride` can't be used, you can put a function overriding abitrary attributes in the list, e.g.
```nix
(self: super: {
  pkg = super.pkg.overridePythonAttrs (oldAttrs: {
    src = fetchFromGitHub { ... };
  });
})
