From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 18 Aug 2026 07:16:05 +0000
Message-ID: <513841.rc3801835233@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3708095624@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3708095624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3801835233
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260818071605.t5ALWCQcKFQx-UOGaY68QFNOB74yIzpRNGc5PGuoxFI@z>

> diff --git a/pkgs/by-name/fa/fastflowlm/package.nix b/pkgs/by-name/fa/fastflowlm/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      unfree
> +    ];
> +    maintainers = with lib.maintainers; [ JohnMolotov ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "flm";
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryNativeCode

Looking at the definitions:

- `binaryFirmware`: Code to be executed on a peripheral device or embedded controller, built by a third party.
- `binaryNativeCode`: Native code to be executed on the target system’s CPU, built by a third party
- `binaryBytecode`: Code to run on a VM interpreter or JIT compiled into bytecode by a third party.

I'd say `binaryFirmware` is right here.
```suggestion
      binaryFirmware
```
