From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] chromium: Mark as insecure
Date: Wed, 20 May 2020 10:48:58 +0000
Message-ID: <88368.rc427915660@nixpkgs.nixlore.dev>
In-Reply-To: <88368.patch.69e4ae56c4b0@nixpkgs.nixlore.dev>
References: <88368@nixpkgs.nixlore.dev> <88368.patch.69e4ae56c4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88368#discussion_r427915660
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
> @@ -86,5 +86,17 @@ mkChromiumDerivation (base: rec {
>      # backported to 19.09. Therefore we'll only maintain M81 for NixOS 19.09
>      # which will give us approx. one month of security updates / time for users
>      # to transition to 20.03 (as per our policy).
> +    knownVulnerabilities = [
> +      # Since the release of M83 the previous version isn't secure anymore:
> +      # - https://chromereleases.googleblog.com/2020/05/stable-channel-update-for-desktop_19.html
> +      # - https://github.com/NixOS/nixpkgs/pull/88206
> +      "CVE-2020-6465" "CVE-2020-6466" "CVE-2020-6467" "CVE-2020-6468"

I like this!

I then past, when deprecating a browser, we tried to add a line that stated that is it no longer being updated instead of just listening the CVEs. I this case I'd probably propose collapsing the issues to a single string and adding a comment stating "This version of chorimium is no longer being updated. Consider switching to the new stable NixOS channel." (or similar).
