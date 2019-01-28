From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gajim: 1.0.3 -> 1.1.2
Date: Mon, 28 Jan 2019 15:40:12 +0000
Message-ID: <54817.rc251468557@nixpkgs.nixlore.dev>
In-Reply-To: <54817.patch.32b3615f6001@nixpkgs.nixlore.dev>
References: <54817@nixpkgs.nixlore.dev> <54817.patch.32b3615f6001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54817#discussion_r251468557
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
> @@ -31,37 +38,37 @@ buildPythonApplication rec {
> [...]
> +    ++ lib.optional enableSpelling gspell
> +    ++ lib.optional enableUPnP gupnp-igd;
>  
>    nativeBuildInputs = [
>      gettext wrapGAppsHook
>    ];
>  
>    propagatedBuildInputs = [

```suggestion
  propagatedBuildInputs = with python3.pkgs; [
```
