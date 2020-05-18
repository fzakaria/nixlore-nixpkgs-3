From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: 3.5.3 -> 3.5.4 | fix / refactor
Date: Mon, 18 May 2020 13:07:56 +0000
Message-ID: <88034.rc426612119@nixpkgs.nixlore.dev>
In-Reply-To: <88034.patch.0e3a063232fc@nixpkgs.nixlore.dev>
References: <88034@nixpkgs.nixlore.dev> <88034.patch.0e3a063232fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88034#discussion_r426612119
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,58 +1,133 @@
> [...]
> +  version = "3.5.4";
>  
> -  src = fetchFromGitHub {
> -    owner = "processing";
> -    repo = "processing";
> -    rev = "processing-0269-${version}";
> -    sha256 = "0ajniy3a0i0rx7is46r85yh3ah4zm4ra1gbllmihw9pmnfjgfajn";
> +  src = fetchTarball {

```suggestion
  src = fetchzip {
```
[2/2]
