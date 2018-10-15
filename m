From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipse: add Eclipse IDE for Java Developers 4.7 and 4.8
Date: Mon, 15 Oct 2018 18:32:41 +0000
Message-ID: <48395.rc225272171@nixpkgs.nixlore.dev>
In-Reply-To: <48395.rc225009936@nixpkgs.nixlore.dev>
References: <48395@nixpkgs.nixlore.dev> <48395.rc225009936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48395#discussion_r225272171
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
> @@ -227,6 +227,42 @@ rec {
> [...]
> +          sha512 = "aec907057873671809dccad5d520fdcc3a5685a8607a57f413972bbd68f95614a2ea3787005b3d05162440690dab44a755fdcdd02b027a4d9d36b3f499e34a10";
> +        }
> +      else throw "Unsupported system: ${stdenv.system}";
> +  };
> +  
> +  eclipse-java-48 = buildEclipse {
> +    name = "eclipse-java-4.8.0";
> +    description = "Eclipse IDE for Java Developers, Oxygen release";

Yeah, I think that should be fine. Alternatively, if you want, then put
```
description = "Eclipse IDE for Java Developers 2018-09"
```
similar to eclipse-platform-49 and eclipse-sdk-49.
