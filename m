From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewindvm: init at 0.20.0
Date: Fri, 18 Dec 2026 23:18:02 +0000
Message-ID: <604425.rc4984456825@nixpkgs.nixlore.dev>
In-Reply-To: <604425.patch.eed246dd4e73@nixpkgs.nixlore.dev>
References: <604425@nixpkgs.nixlore.dev> <604425.patch.eed246dd4e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604425#discussion_r4984456825
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218231802._BZ7Z4Zhj4EJo2jofWQTw01FPkzcOwy6FEU_nREa4Wg@z>

> diff --git a/pkgs/by-name/re/rewindvm/guest.nix b/pkgs/by-name/re/rewindvm/guest.nix
> @@ -0,0 +1,115 @@
> [...]
> +#
> +# The initramfs is laid out like the Nix build sandbox: /bin/sh is the
> +# sandbox shell, /etc/passwd and /etc/group name nixbld and nobody, and
> +# /build is the builder's home. The monitor appends one more archive at run
> +# time with the job to run. The archive is uncompressed, since the guest
> +# would only spend exits decompressing the archive. The hash of the
> +# initramfs is part of the id of every run, so the archive is reproducible:
> +# every file is owned by root with the same timestamp, in sorted order.

From the [AI guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#use-of-llm-output-in-prose):

> In general, and subject to the exemptions below, prose in comments, issues, pull request descriptions, and reviews, as well as in commit message bodies (after the first line), must not contain LLM output.
