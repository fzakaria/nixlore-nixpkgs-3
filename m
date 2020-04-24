From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 24 Apr 2020 02:11:36 +0000
Message-ID: <84117.rc414241638@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r414241638
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  postFixup = stdenv.lib.optionals useVulkan ''
> +    wrapProgram $out/bin/yuzu --prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://yuzu-emu.org";
> +    description = "An experimental Nintendo Switch emulator";
> +    license = with licenses; [ gpl2 cc-by-nd-30 cc0 ];

According to the readme:

```suggestion
    license = with licenses; [
      gpl2Plus
      # icons
      cc-by-nd-30
      cc0
    ];
```
