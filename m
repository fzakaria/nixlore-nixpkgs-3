From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Tue, 28 Feb 2017 10:32:22 +0000
Message-ID: <13134.c283003321@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-283003321
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not yet fixed. I have stumbled on this recently.

@a1russell There is a lot to learn from https://github.com/NixOS/nixpkgs/blob/f66d7823ece6fa4bf99e56fa4b4cb0ab16522839/nixos/modules/config/system-path.nix#L129-L155

1. > I still am not aware of how to manually add a postBuild for systemPackages.

   Well, you cannot do that yet. It is not modular. See the `# !!! Hacky, should modularise.` ? Good news is that custom postBuilds are not needed for this issue. See below.

2. > Alright, installing `shared_mime_info` explicitly [...] does create [...], although nothing else exists in /run/current-system/sw/share/mime besides that.

   I had better luck by adding `desktop_file_utils` which contains `update-desktop-database`. This created the required `$out/share/applications/mimeinfo.cache`. Now applications are picked by default.
   See the `# outputs TODO: note that the tools will often not be linked by default` ?

This situation needs to be improved. Asking to manually install `shared_mime_info` and `desktop_file_utils` is unfriendly. Also, only /nixos/modules/config/system-path.nix has this postBuild. I am not quite sure how it is supposed to work for user-installed packages, but I had to copy that postBuild to my buildEnv (my setup is like #13187).

@vcunat You added the remark 2. at https://github.com/NixOS/nixpkgs/commit/ab8a691d059b364c435a1871ae2ef70a578685d8#diff-dcba170e079cd72958889058d01a4a02R133. Do you think that it would be a good idea to make buildEnv depend on `shared_mime_info` and `desktop_file_utils` directly ?
