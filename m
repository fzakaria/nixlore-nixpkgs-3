From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Mon, 26 Dec 2016 18:16:35 +0000
Message-ID: <21243.rc93880052@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc93876927@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc93876927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r93880052
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> +<chapter xmlns="http://docbook.org/ns/docbook"
> +         xmlns:xlink="http://www.w3.org/1999/xlink"
> +         xml:id="chap-overlays">
> +
> +<title>Overlays</title>
> +
> +<para>This chapter describes how to extend and change Nixpkgs content using
> +overlays.  Overlays are used to add phases in the fix-point used by Nixpkgs

Yes, one phase / layer is one overlay, which is a single function `self: super: { ... }`. Maybe I should use the term layer instead of phase?
