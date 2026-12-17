From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 17 Dec 2026 17:45:47 +0000
Message-ID: <595697.rc4966532131@nixpkgs.nixlore.dev>
In-Reply-To: <595697.patch.618c0cb4768b@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.patch.618c0cb4768b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4966532131
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217174547.neniwbdczX2BKTC18ZmTViSmbOee69Do6An1G1-neic@z>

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

This should always be true, if tests fail, disable them and write a commend, why they're disabled. I beg you on this. We don't want untestet broken packages in nixpkgs.
