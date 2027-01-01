From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Fri, 01 Jan 2027 13:40:48 +0000
Message-ID: <553364.rc5116827689@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580423314@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580423314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5116827689
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101134048.Hz1tSU-jXqQhch_8e8LqVGKkvGo4mMZllX7-mVgPgVg@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +    ```
> +  */
> +  optionToDoc' =
> +    {
> +      mode ? "input",
> +    }:
> +    assert elem mode [
> +      "input"

technically i do see opportunities for us to annotate those with (upstream) JSON Schemas for these use-cases, but i suppose that shouldn't have to be in scope for this particular PR.

let's mark this thread as resolved then.
