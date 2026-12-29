From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Tue, 29 Dec 2026 02:29:30 +0000
Message-ID: <553364.rc5081179554@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580522252@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580522252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5081179554
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229022930.PR4ryJsl6yPQydOrSfV3XN6b_4h1DplMbD6ruIeuH7s@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +  */
> +  optionToDoc' =
> +    {
> +      mode ? "input",
> +    }:
> +    assert elem mode [
> +      "input"
> +      "output"

fair point, i haven't tried plugging the output into rjsf / jsonforms yet (only validated against draft 2020-12 metaschema with `check-jsonschema`). probably worth toning down the PR description too since the main goal here is a clean structural replacement for `optionAttrSetToDocList` rather than solving every form UX quirk upfront
