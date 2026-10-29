From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Thu, 29 Oct 2026 18:40:03 +0000
Message-ID: <473285.rc4416450667@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r4416450667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029184003.nMl32z8VLpRjJsZ2vuUtG9Gi5PasOx8J4cDnQanuIZw@z>

> diff --git a/pkgs/by-name/je/jelu/package.nix b/pkgs/by-name/je/jelu/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      --add-flags "-jar $out/share/jelu/jelu.jar" \
> +      --set JAVA_HOME ${jre}
> +    runHook postInstall
> +  '';
> +  passthru.tests = {
> +    inherit (nixosTests) jelu;
> +  };
> +  meta = {

```suggestion

  strictDeps = true;
  __structuredAttrs = true;

  src = fetchurl {
    url = "https://github.com/bayang/jelu/releases/download/v${finalAttrs.version}/jelu-${finalAttrs.version}.jar";
    hash = "sha256-0UWCNqggozVruXTpQ1/gu244RQhVCmYjPc2zb1bJZGk=";
  };

  dontUnpack = true;

  nativeBuildInputs = [ makeWrapper ];

  # TODO: Build from source using buildGradleApplication
  installPhase = ''
    runHook preInstall
    install -Dm444 $src $out/share/jelu/jelu.jar
    makeWrapper ${lib.getExe jre} $out/bin/jelu \
      --add-flags "-jar $out/share/jelu/jelu.jar" \
      --set JAVA_HOME ${jre}
    runHook postInstall
  '';

  passthru.tests = {
    inherit (nixosTests) jelu;
  };

  meta = {
```
we don't need to be afraid of some space for clarity
