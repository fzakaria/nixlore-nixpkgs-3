From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode-browse: init at 0.4.0
Date: Tue, 10 Nov 2026 18:21:46 +0000
Message-ID: <585097.rc4528798933@nixpkgs.nixlore.dev>
In-Reply-To: <585097.rc4516594984@nixpkgs.nixlore.dev>
References: <585097@nixpkgs.nixlore.dev> <585097.rc4516594984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097#discussion_r4528798933
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110182146.oiCmOJlNxYDCXqfwGYsQeWj5HtNLMssIIK_-N1rGkjA@z>

> diff --git a/pkgs/by-name/op/opencode-browse/package.nix b/pkgs/by-name/op/opencode-browse/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  meta = {
> +    description = "MCP server and CLI for automating a signed-in Chromium browser";
> +    homepage = "https://github.com/anomalyco/browse";
> +    changelog = "https://github.com/anomalyco/browse/releases/tag/v${finalAttrs.version}";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +      isc

Upstream declares MIT for the Browse package itself, but the published npm bundle vendors runtime dependencies with their own licenses: `patchright-core` (Apache-2.0, the Playwright fork providing the browser automation layer) and `pixelmatch` (ISC, used for screenshot comparison). Since the package distributes those files, `meta.license` combines them with `lib.licenses.AND` — the current nixpkgs form for compound SPDX `AND` expressions (same pattern as e.g. `opentyrian` or `python-ldap`). The comment above the attribute names which dependency contributes which license. Added in b1b19b6.
