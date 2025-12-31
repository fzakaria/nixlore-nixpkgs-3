From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Wed, 31 Dec 2025 00:16:01 +0000
Message-ID: <473285.rc2654345013@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r2654345013
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251231001601.5tdiZfGfR8Twyppdp05WEpy9vzLOZ1CUANFYxULAXsk@z>

> diff --git a/pkgs/by-name/je/jelu/package.nix b/pkgs/by-name/je/jelu/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    homepage = "https://github.com/bayang/jelu";
> +    changelog = "https://github.com/bayang/jelu/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ m0streng0 ];
> +    platforms = platforms.all;
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    mainProgram = "jelu";
> +  };

```suggestion
  meta = {
    description = "Self hosted read and to-read list book tracker";
    longDescription = ''
      Jelu is a self-hosted book tracking application that allows you to track
      what you have read, what you are reading, and what you want to read.
      It provides an alternative to online services like Goodreads, giving you
      full control over your reading data.
    '';
    homepage = "https://github.com/bayang/jelu";
    changelog = "https://github.com/bayang/jelu/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ m0streng0 ];
    platforms = lib.platforms.all;
    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
    mainProgram = "jelu";
  };
```
