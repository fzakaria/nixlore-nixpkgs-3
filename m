From: "aexoxea" <aexoxea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unable to download: HTTP error 200 (curl error: Timeout was reached);
Date: Sat, 20 Jul 2019 06:49:25 +0000
Message-ID: <65015.c513442685@nixpkgs.nixlore.dev>
In-Reply-To: <65015@nixpkgs.nixlore.dev>
References: <65015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65015#issuecomment-513442685
X-GitHub-Login: aexoxea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having this issue with one of my computers, starting a bit over a month ago. I have two computers running NixOS at the same location (and sharing the same slow connection), one on channel `nixos-unstable` and one on channel `nixos-19.03` (both were originally installed as 19.03).

The `unstable` computer has the issue, the `19.03` computer doesn't.

Further, the `unstable` computer only has the issue if it's using Nix from the `unstable` channel; after switching it to using Nix from the `19.03` channel as a workaround (i.e. setting `nix.package = pkgs.stable.nix`, using a `nixpkgs.config.packageOverrides` to define `stable`), this issue went away.

The issue doesn't happen if I download the failed files directly (e.g. `curl -O https://cache.nixos.org/nar/<hash>.nar.xz`). It also doesn't happen where the derivation fetches the files directly (e.g. NVIDIA drivers), only where Nix is using curl to get cached derivations from cache.nixos.org.

From observations, it appears that:

- The timeout is always 300 seconds. I haven't set a `connect-timeout` for Nix, and to my understanding (from the Nix and Nixpkgs manuals) there aren't any timeouts set by default. I do note that Nix has a hardcoded 300 second low-speed timeout (see [libstore/download.cc#L247](https://github.com/NixOS/nix/blob/0baf7dc25e0a5fcd25dcd9d9cb737c682d01e4e7/src/libstore/download.cc#L247) and [libstore/download.cc#L305-L306](https://github.com/NixOS/nix/blob/0baf7dc25e0a5fcd25dcd9d9cb737c682d01e4e7/src/libstore/download.cc#L305-L306)), but that might be coincidental.

- The timeout seems to be spurious. I've watched several cases where everything seems normal: no problem with the connection, Nix is happily extracting files under `\nix\store`... but the download suddenly 'times out', seemingly for no other reason than because 300 seconds have elapsed.

- Setting `nix.maxJobs = 1` (the default) helps avoid other timeouts on my slow connection, but doesn't seem to help with these specific timeouts (except insofar as it lessens the number of them).

As @duhirsch noted, the next Nix release will support resumable NAR downloads (which is excellent :+1:) in response to [Nix#2952](https://github.com/NixOS/nix/issues/2952) (in which the same timeout messages can be seen). However, I feel that still leaves the question of why these specific timeouts happen to begin with.

Hope this helps :smiley:.

(p.s. I'm in Australia, as are the computers involved.)

(p.p.s. I did try disabling IPv6 as an alternative – `networking.enableIPv6 = false;`, removing it from the connection in NetworkManager and monitoring to confirm the cache download was happening over IPv4 – but that did not work for me.)
