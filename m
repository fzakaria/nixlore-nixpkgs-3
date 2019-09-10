From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 10 Sep 2019 01:18:47 +0000
Message-ID: <68020.rc322516994@nixpkgs.nixlore.dev>
In-Reply-To: <68020.patch.e109d758daf1@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.patch.e109d758daf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r322516994
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/search.js b/doc/doc-support/search.js
> @@ -18,8 +18,34 @@ document.addEventListener("DOMContentLoaded", function(event) {
> [...]
>  
> +// Copies the docbook TOC.
> +// The original one will be kept with all non-active nodes closed.
> +// The one we copy is the global menu.
> +const makeGlobalTOC = function () {
> +    const $body = document.body;
> +
> +    const $candidates = [].concat(

You can just use `$body.querySelector(".section > .toc, .chapter > .toc, .book > .toc")`
