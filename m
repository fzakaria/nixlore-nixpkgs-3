From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 15 Nov 2026 21:59:45 +0000
Message-ID: <553364.rc4580423314@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4580423314
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115215945.iOS6w5WuIc7fgFNhujuwyvVmt82Xctj9g8qALj1onqA@z>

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

while not strictly mentioned in the PR body, i suppose in line with this `input` side, the PR's motivation mentions the use-case of web configuration forms. do note that, without further mitigation, that eventually runs into [RFC 42](https://github.com/NixOS/rfcs/pull/42)'s loosely-typed `settings` fields, or worse yet, stringly-typed `extraConfig`.
(for fediversity, we tried getting JSON Schema to fill those gaps, but that's definitely more long tail than low-hanging fruit.)
