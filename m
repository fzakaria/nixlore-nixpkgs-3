From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 3.2.0 -> 3.3.0
Date: Wed, 29 Jan 2020 22:41:47 +0000
Message-ID: <78784.rc372671689@nixpkgs.nixlore.dev>
In-Reply-To: <78784.patch.3922c927ab55@nixpkgs.nixlore.dev>
References: <78784@nixpkgs.nixlore.dev> <78784.patch.3922c927ab55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78784#discussion_r372671689
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lego/default.nix b/pkgs/tools/admin/lego/default.nix
> @@ -2,18 +2,23 @@
> [...]
> -  modSha256 = "0k3p11cji3p4nzr8aia8hp01wyx1qfx84259dwbfwg1b32ln8rkc";
> +  modSha256 = "0jirpfd427317px0fd630bmi3li6zc5vihydwmwbj0qsfvhn4qm4";
>    subPackages = [ "cmd/lego" ];
>  
> +  buildFlagsArray = ''
> +    -ldflags=
> +      -X main.version=${version}
> +  '';

This is pretty confusing; how about something like:

```suggestion
  buildFlagsArray = [
    "-ldflags='-X main.version=${version}'"
  ];
```
