From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ob-xf: 1.0.3 -> 1.1.0
Date: Wed, 23 Dec 2026 18:09:08 +0000
Message-ID: <605904.rc5036643522@nixpkgs.nixlore.dev>
In-Reply-To: <605904@nixpkgs.nixlore.dev>
References: <605904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605904#discussion_r5036643522
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223180908.kfkC9BVQ5IA4zCqt5tT5Oq5RQg9RzY19h4TdkC-OHrk@z>

> diff --git a/pkgs/by-name/ob/ob-xf/package.nix b/pkgs/by-name/ob/ob-xf/package.nix
> @@ -19,26 +20,32 @@
> [...]
> +
> +      cat > BUILD_VERSION <<EOF
> +      SST_VERSION_INFO
> +      dbce2e0e
> +      v${finalAttrs.version}
> +      main
> +      EOF
>    '';

Why not just strip the date?
```suggestion
  postPatch = ''
    # Upstream derives the fourth version component from the date, which is
    # negative with SOURCE_DATE_EPOCH.
    substituteInPlace CMakeLists.txt \
      --replace-fail '.''${PART3}' ''

    cat > BUILD_VERSION <<EOF
    SST_VERSION_INFO
    dbce2e0e
    v${finalAttrs.version}
    main
    ${finalAttrs.version}
    EOF
  '';
```
