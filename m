From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Thu, 29 Oct 2026 18:40:02 +0000
Message-ID: <473285.rc4416450421@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r4416450421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029184002.aQWPmZdAyZojh5CwJj8mhIEERHl4_GWEl1339YkP_Ss@z>

> diff --git a/pkgs/by-name/je/jelu/package.nix b/pkgs/by-name/je/jelu/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    url = "https://github.com/bayang/jelu/releases/download/v${finalAttrs.version}/jelu-${finalAttrs.version}.jar";
> +    hash = "sha256-0UWCNqggozVruXTpQ1/gu244RQhVCmYjPc2zb1bJZGk=";
> +  };
> +  dontUnpack = true;
> +  nativeBuildInputs = [ makeWrapper ];
> +  # TODO: Build from source using buildGradleApplication once Gradle build support
> +  # is more mature. Currently using pre-built JAR due to complex build process
> +  # combining Java (Gradle) and Node.js (for the web UI).

It is not complex to build the frontend extra and then symlinking it in before building the jar.
