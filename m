From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix paperless, python.pkgs.django_extensions
Date: Fri, 10 Jan 2020 21:57:20 +0000
Message-ID: <77470.rc365446576@nixpkgs.nixlore.dev>
In-Reply-To: <77470.patch.bf2c5158a7b8@nixpkgs.nixlore.dev>
References: <77470@nixpkgs.nixlore.dev> <77470.patch.bf2c5158a7b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77470#discussion_r365446576
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-extensions/default.nix b/pkgs/development/python-modules/django-extensions/default.nix
> @@ -16,6 +16,13 @@ buildPythonPackage rec {
>      sha256 = "0053yqq4vq3mwy7zkfs5vfm3g8j9sfy3vrc6xby83qlj9wz43ipi";
>    };
>  
> +  patches = [

do you mind adding a comment so it's easy to review is this is still applicable in future updates
```suggestion
  patches = [
    # fixes issue with ...., should be able to be removed in next release
```
