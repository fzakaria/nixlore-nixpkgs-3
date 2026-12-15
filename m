From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nori, nori-cli: init at 1.3.5
Date: Tue, 15 Dec 2026 21:17:34 +0000
Message-ID: <585652.rc4936932166@nixpkgs.nixlore.dev>
In-Reply-To: <585652.patch.6c3a35f775fa@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev> <585652.patch.6c3a35f775fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652#discussion_r4936932166
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215211734.R7NBkGbAYxrnsZBsV-zRcsIVfJDzx3ksy6_KtZ2dso4@z>

> diff --git a/pkgs/by-name/no/nori-cli/common.nix b/pkgs/by-name/no/nori-cli/common.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "uniffi-0.32.1" = "sha256-oPc1F6sVQvDOp6fhOvYG96gbSDef1RlF0JgRk8eRTbA=";
> +    };
> +  };
> +}

This seems like an unnecessary file, it exists twice, so it doesnt reduce boilerplate, and its also only used once each. 

Let me know if im missing something, but it seems like this should just go into each package file itself.
