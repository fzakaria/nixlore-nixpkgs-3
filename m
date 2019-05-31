From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add libcoap
Date: Fri, 31 May 2019 19:39:41 +0000
Message-ID: <62320.rc289526317@nixpkgs.nixlore.dev>
In-Reply-To: <62320.patch.14210075f1f0@nixpkgs.nixlore.dev>
References: <62320@nixpkgs.nixlore.dev> <62320.patch.14210075f1f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62320#discussion_r289526317
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/libcoap/default.nix b/pkgs/applications/networking/libcoap/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "libcoap";
> +    owner = "obgm";
> +    rev = "v4.2.0";
> +    fetchSubmodules = true;
> +    sha256 = "0mmvkq72i4rda6b7g93qrwg2nwh2rvkq4xw70yppj51hsdrnpfl7";
> +  };
> +  buildInputs = [

Since these are run during the build, they should go to `nativeBuildInputs`.
```suggestion
  nativeBuildInputs = [
```
