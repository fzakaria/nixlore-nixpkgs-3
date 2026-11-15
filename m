From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.options: add `optionToDoc`
Date: Sun, 15 Nov 2026 22:50:50 +0000
Message-ID: <553364.rc4580602663@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.ae62d81c218e@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.ae62d81c218e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4580602663
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115225050.e15I6_zwl23pXqAdQjM6oiWZ5Yit2sV9XMoCpAXxEks@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +      properties = {
> +        boot = {
> +          type = "object";
> +          properties = {
> +            enable = {
> +              default = false;
> +              description = "Enable boot";
> +              readOnly = false;

note that the `readOnly` keyword means something different in JSON Schema than it does in nix
