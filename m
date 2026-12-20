From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htb-toolkit: init at 1.0.0
Date: Sun, 20 Dec 2026 15:46:24 +0000
Message-ID: <571504.rc4993725051@nixpkgs.nixlore.dev>
In-Reply-To: <571504.rc4916871136@nixpkgs.nixlore.dev>
References: <571504@nixpkgs.nixlore.dev> <571504.rc4916871136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571504#discussion_r4993725051
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    substituteInPlace src/appkey.rs \
> +      --replace-fail secret-tool ${lib.getExe libsecret}
> +    substituteInPlace src/vpn.rs \
> +      --replace-fail "arg(\"openvpn\")" "arg(\"${openvpn}/bin/openvpn\")" \
> +      --replace-fail "arg(\"killall\")" "arg(\"${killall}/bin/killall\")"
> +    substituteInPlace src/main.rs \
> +      --replace-fail 'prompt_change=true' 'prompt_change=false'
> +  '';

The codebase was done years years ago and probably it could be improved. About removing this piece of code, I am not sure because they need to refer to Nix bin paths. I don't think I can do this directly upstream because the tool is OS agnostic, but if there is a way to make the code working for both Nix and other distros for these bin paths, it would be great. PS: if you could improve the codebase, new PRs are welcome.
