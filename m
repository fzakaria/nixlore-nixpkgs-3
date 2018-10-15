From: "joakim1999" <joakim1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipse: add Eclipse IDE for Java Developers 4.7 and 4.8
Date: Mon, 15 Oct 2018 14:44:54 +0000
Message-ID: <48395.rc225193017@nixpkgs.nixlore.dev>
In-Reply-To: <48395.rc225009889@nixpkgs.nixlore.dev>
References: <48395@nixpkgs.nixlore.dev> <48395.rc225009889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48395#discussion_r225193017
X-GitHub-Login: joakim1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
> @@ -227,6 +227,42 @@ rec {
> [...]
> +        fetchurl {
> +          url = http://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/technology/epp/downloads/release/oxygen/3a/eclipse-java-oxygen-3a-linux-gtk.tar.gz;
> +          sha512 = "aec907057873671809dccad5d520fdcc3a5685a8607a57f413972bbd68f95614a2ea3787005b3d05162440690dab44a755fdcdd02b027a4d9d36b3f499e34a10";
> +        }
> +      else throw "Unsupported system: ${stdenv.system}";
> +  };
> +  
> +  eclipse-java-48 = buildEclipse {

Don't know how i missed that.  I am gonna fix that and also gonna make an eclipse-java entry for latest version.
