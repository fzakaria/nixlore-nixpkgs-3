From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 15 Nov 2026 22:28:32 +0000
Message-ID: <553364.rc4580522252@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4580522252
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115222832.scz3aaPW9sg9m_QvTX0vQMySY7wMPiO4aRa21UDYN_w@z>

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

the PR motivation mentions the use-cases of facilitating validation, IDEs and web configuration forms. given i believe the outputs here might not validate yet,it would maybe be good to report on actual experience using the outputs from this with such downstream tools, to validate the approach here. for web forms, that could be as simple as trying it out with [rjsf](https://rjsf-team.github.io/react-jsonschema-form/) or [JSON Forms](https://jsonforms.io/) or [JSFE](https://jsfe.js.org/Sink/AllFeatures), for example.
