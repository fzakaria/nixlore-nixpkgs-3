From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slstatus: init at unstable-2018-03-28
Date: Thu, 29 Mar 2018 09:22:47 +0000
Message-ID: <37706.rc177999393@nixpkgs.nixlore.dev>
In-Reply-To: <37706.rc176914686@nixpkgs.nixlore.dev>
References: <37706@nixpkgs.nixlore.dev> <37706.rc176914686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37706#discussion_r177999393
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4802,6 +4802,10 @@ with pkgs;
>  
>    slsnif = callPackage ../tools/misc/slsnif { };
>  
> +  slstatus = callPackage ../applications/misc/slstatus {
> +    conf = config.slstatus.conf or null;

This allows you to set this specific `config`-entry in, for example, your `~/.nixpkgs/config.nix` file.

```nix
{
  slstatus.conf = ''
    #define MAXLEN 2048

    static const int interval = 15000;
    static const char unknown_str[] = "NA";

    static const struct arg args[] = { … };
  '';
}
```
