From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvin: init at 19.1.0
Date: Sat, 12 Jan 2019 16:42:49 +0000
Message-ID: <53839.rc247318337@nixpkgs.nixlore.dev>
In-Reply-To: <53839.patch.6be5e679b188@nixpkgs.nixlore.dev>
References: <53839@nixpkgs.nixlore.dev> <53839.patch.6be5e679b188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53839#discussion_r247318337
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/marvin/default.nix b/pkgs/applications/science/chemistry/marvin/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    makeWrapper $out/opt/chemaxon/marvinsuite/MarvinSketch $out/bin/MarvinSketch --set INSTALL4J_JAVA_HOME "${jre}"
> +    makeWrapper $out/opt/chemaxon/marvinsuite/MarvinView $out/bin/MarvinView --set INSTALL4J_JAVA_HOME "${jre}"
> +    makeWrapper $out/opt/chemaxon/marvinsuite/bin/cxcalc $out/bin/cxcalc --set INSTALL4J_JAVA_HOME "${jre}"
> +    makeWrapper $out/opt/chemaxon/marvinsuite/bin/cxtrain $out/bin/cxtrain --set INSTALL4J_JAVA_HOME "${jre}"
> +    makeWrapper $out/opt/chemaxon/marvinsuite/bin/evaluate $out/bin/mview --set INSTALL4J_JAVA_HOME "${jre}"
> +    makeWrapper $out/opt/chemaxon/marvinsuite/bin/molconvert $out/bin/mview --set INSTALL4J_JAVA_HOME "${jre}"
> +    makeWrapper $out/opt/chemaxon/marvinsuite/bin/msketch $out/bin/msketch --set INSTALL4J_JAVA_HOME "${jre}"
> +    makeWrapper $out/opt/chemaxon/marvinsuite/bin/mview $out/bin/mview --set INSTALL4J_JAVA_HOME "${jre}"

Nit: You can probably write a loop like 
```
for i in cxcalc cxtrain etc; do
   makeWrapper $out/opt/chemaxon/marvinsuite/bin/$i $out/bin/$i --set INSTALL4J_JAVA_HOME "${jre}";
done
```
