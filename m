From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2019.01.20 -> 2019.07.01
Date: Wed, 03 Jul 2019 18:24:02 +0000
Message-ID: <64255.rc300097319@nixpkgs.nixlore.dev>
In-Reply-To: <64255@nixpkgs.nixlore.dev>
References: <64255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64255#discussion_r300097319
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/revert-uncaught-exceptions.patch b/pkgs/applications/editors/kakoune/revert-uncaught-exceptions.patch
> @@ -0,0 +1,73 @@
> [...]
> +Date: Wed, 3 Jul 2019 12:31:58 -0400
> +Subject: [PATCH] Revert "Fix BufferedWriter triggering std::terminate on
> + exception when writing"
> +
> +This reverts commit 262ef9b4e3d8bcd9252603778a12a3900024f23c.
> +
> +This requires the Mac OS C++ ABI to be >= 10.12, which is not currently
> +the case on the Nix build system.

Is upstream aware of this? If they don’t want to support older ABIs that’s fine, but seems a shame for me considering how small the change is.
