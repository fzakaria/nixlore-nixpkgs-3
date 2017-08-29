From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: explain pull request template
Date: Tue, 29 Aug 2017 13:46:19 +0000
Message-ID: <28589.rc135793339@nixpkgs.nixlore.dev>
In-Reply-To: <28589.patch.aae774571e6f@nixpkgs.nixlore.dev>
References: <28589@nixpkgs.nixlore.dev> <28589.patch.aae774571e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28589#discussion_r135793339
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
> @@ -224,6 +224,134 @@ Additional information.
> [...]
> +      Depending on the operating system access to other resources are blocked
> +      as well (ex. inter process communication is isolated on Linux); see <link
> +      xlink:href="https://nixos.org/nix/manual/#description-45">build-use-sandbox</link>
> +      in nix manual for details.
> +    </para>
> +    <para>
> +      Sandboxes are not enabled by default in Nix as there are cases where it
> +      makes building packages harder (for example <command>npm

Sandboxing is disabled by default not because it is harder, but because it is slower: https://github.com/NixOS/nix/issues/179
