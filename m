From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verus: init at 0.2026.12.13.c2ee748
Date: Thu, 17 Dec 2026 22:35:52 +0000
Message-ID: <595697.rc4970199209@nixpkgs.nixlore.dev>
In-Reply-To: <595697.rc4966532131@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.rc4966532131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4970199209
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223552.y50CKzot1TjCk7PRtcDVtOs_XUAT94SArzkMrmy0BtM@z>

> diff --git a/pkgs/by-name/ve/verus/package.nix b/pkgs/by-name/ve/verus/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    for program in verus cargo-verus; do
> +      makeWrapper $out/lib/verus/$program $out/bin/$program ${lib.escapeShellArgs wrapperArgs}
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  doCheck = false;

> We don't want untestet broken packages in nixpkgs

It wasn't untested before. We still had `installCheckPhase`. It turns out running upstream's tests was much more difficult than expected (see the linked PRs below), but I enabled those as well.
