From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Mon, 26 Dec 2016 18:19:23 +0000
Message-ID: <21243.rc93880142@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc93877017@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc93877017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r93880142
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +
> +
> +
> +<section xml:id="sec-overlays-install">
> +<title>Installing Overlays</title>
> +
> +<para>Overlays are looked for in the following order, the first valid one is
> +considered, and all the rest are ignored:

What I meant is the fallback logic, we consider the environment variable `NIXPKGS_OVERLAYS`, and check if this is a directory.  Then we do the same check for the `$HOME/.nixpkgs/overlays`.

I agree, we should throw if `NIXPKGS_OVERLAYS` is set, but the content does not validate.
But I do not think we should do anything if the `$HOME/.nixpkgs/overlays` directory does not exists.
