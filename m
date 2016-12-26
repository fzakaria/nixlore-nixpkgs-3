From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Mon, 26 Dec 2016 16:57:12 +0000
Message-ID: <21243.rc93877017@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r93877017
X-GitHub-Login: teh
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

Why would we ignore invalid files instead of throwing an error? This seems like a recipe for "silent, hard-to-debug" problems?
