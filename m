From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htb-toolkit: init at 1.0.0
Date: Mon, 14 Dec 2026 17:03:03 +0000
Message-ID: <571504.rc4916871136@nixpkgs.nixlore.dev>
In-Reply-To: <571504.patch.a9ab6ed67204@nixpkgs.nixlore.dev>
References: <571504@nixpkgs.nixlore.dev> <571504.patch.a9ab6ed67204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571504#discussion_r4916871136
X-GitHub-Login: DerDennisOP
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

```suggestion
```
I'd recommend fixing it upstream reading either from PATH or adding HTBTK_KILLALL_BIN as a env war, and adding a wrapper. Or asking the user to start the program with sudo, instead of invoking sudo. Whatever works. The codebase is also a bit messy, as i looked through it, not using color crates, and not having uniform error codes for the error messages (currently it's using println statments)
