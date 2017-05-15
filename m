From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diary: init at 0.3
Date: Mon, 15 May 2017 05:26:22 +0000
Message-ID: <25783.rc116412483@nixpkgs.nixlore.dev>
In-Reply-To: <25783.patch.46398d5e0f70@nixpkgs.nixlore.dev>
References: <25783@nixpkgs.nixlore.dev> <25783.patch.46398d5e0f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25783#discussion_r116412483
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/diary/default.nix b/pkgs/applications/misc/diary/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/in0rdr/diary";
> +    description = "Simple CLI diary";
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
> +    platforms = with stdenv.lib.platforms; linux;

You don't need `with` in that case, it will just increase runtime.
