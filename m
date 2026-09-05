From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat-engine: init at 7.7.3.1
Date: Sat, 05 Sep 2026 16:25:32 +0000
Message-ID: <560244.rc3941245635@nixpkgs.nixlore.dev>
In-Reply-To: <560244.patch.31baefcd5882@nixpkgs.nixlore.dev>
References: <560244@nixpkgs.nixlore.dev> <560244.patch.31baefcd5882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560244#discussion_r3941245635
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260905162532.pbSCdtV85ykEavnbBRIEDZiQmLLF3QEKPMVPrnvpLO4@z>

> diff --git a/pkgs/by-name/ch/cheat-engine/package.nix b/pkgs/by-name/ch/cheat-engine/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    description = "Memory scanner/debugger for games, used for educational purposes";
> +    homepage = "https://cheatengine.org/";
> +    license = licenses.unfree;
> +    sourceProvenance = [ sourceTypes.binaryNativeCode ];
> +    platforms = platforms.linux;
> +    mainProgram = "cheat-engine";
> +    maintainers = [ maintainers.mschuwalow ];
> +  };

```suggestion
  meta = {
    description = "Memory scanner/debugger for games, used for educational purposes";
    homepage = "https://cheatengine.org/";
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = lib.platforms.linux;
    mainProgram = "cheat-engine";
    maintainers = [ lib.maintainers.mschuwalow ];
  };
```
