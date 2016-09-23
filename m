From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rfc htpdate
Date: Fri, 23 Sep 2016 22:47:13 +0000
Message-ID: <18818.rc80339800@nixpkgs.nixlore.dev>
In-Reply-To: <18818.rc79892649@nixpkgs.nixlore.dev>
References: <18818@nixpkgs.nixlore.dev> <18818.rc79892649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18818#discussion_r80339800
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/htpdate.nix b/nixos/modules/services/networking/htpdate.nix
> @@ -0,0 +1,83 @@
> [...]
> +    systemd.services.htpdate = {
> +      description = "htpdate daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "forking";
> +        PIDFile = "/var/run/htpdate.pid";
> +        ExecStart = concatStringsSep " " [
> +          "${htpdate}/bin/htpdate"

@Jookia Something like this should work:

```
ExecStart = ''
  blah \
  foo \
  bar
''
```
