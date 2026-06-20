From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Sat, 20 Jun 2026 19:11:27 +0000
Message-ID: <475318.rc3447370186@nixpkgs.nixlore.dev>
In-Reply-To: <475318.rc3441371663@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev> <475318.rc3441371663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#discussion_r3447370186
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260620191127.UvZHqfXLh92xk8hKvNk_s-qOqhHz_ejxRzxWPs5aOd8@z>

> diff --git a/pkgs/by-name/wa/waterfox-unwrapped/package.nix b/pkgs/by-name/wa/waterfox-unwrapped/package.nix

> `--disable-crashreporter`, can be done with `.override { ... },`

Already done in `.override`.
> `export MOZ_REQUIRE_SIGNING=`, ditto,

Already done with `requireSigning = false;`.
> `MOZ_TELEMETRY_REPORTING=`, can only be applied via configuration file or patching like Librewolf does it;
 
Should already be off by default. All of the features it is supposed to enabled / disabled are setup correctly.
> There are others less important like:

Should only be build optimizations which we can enable but that I personally don't really want to mess with. We had some issues with them on the LibreWolf browser. They shouldn't affect the fingerprinting / have any difference on the users end. JPEG XL is already enabled by default so the flag isn't necessary.
