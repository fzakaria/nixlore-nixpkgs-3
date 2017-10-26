From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsawk: init at 1.5-pre
Date: Thu, 26 Oct 2017 02:03:57 +0000
Message-ID: <30810.rc147031129@nixpkgs.nixlore.dev>
In-Reply-To: <30810.rc147019902@nixpkgs.nixlore.dev>
References: <30810@nixpkgs.nixlore.dev> <30810.rc147019902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30810#discussion_r147031129
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/jsawk/default.nix b/pkgs/tools/text/jsawk/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    wrapProgram $out/bin/jsawk \
> +      --prefix PATH : "${spidermonkey}/bin"
> +  '';
> +
> +  meta = {
> +    description = "Jsawk is like awk, but for JSON";
> +    homepage = https://github.com/micha/jsawk;
> +    license = "unknown";

If there's no license, it means that by default it should be `unfree`. But there is, https://github.com/micha/jsawk/blob/5a14c4af3c7b59807701b70a954ecefc6f77e978/jsawk#L11 says "no rights reserved", so I feel like it can be `publicDomain`? But then, the PKGBUILD says "unknown", and the author accepted it too: https://github.com/micha/jsawk/pull/24, so it's slightly conflicting there. But I still think it's ok to go with `publicDomain`. Otherwise maybe you'd want to ask upstream for clarification about "no rights reserved" vs "unknown"?
