From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify broken
Date: Sat, 24 Nov 2012 20:28:06 +0000
Message-ID: <195.c10683317@nixpkgs.nixlore.dev>
In-Reply-To: <195@nixpkgs.nixlore.dev>
References: <195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195#issuecomment-10683317
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the Nix expression and I can launch spotify. However, spotify tries to open the file /nix/store/...-spotify-0.8.4.103/bin/chrome.pak. The file is present in /nix/store/...-spotify-0.8.4.103/share/spotify/chrome.pak. I cannot find a reason why spotify is looking for that file in /bin and I assume I broke something. Any suggestions on this one?

Additionally I am not quite sure if the Nix expression [1] is correct. For instance I need to symlink libgconf-2.so.4 to $out/lib and I doubt that it's needed. However, if I don't spotify complains about libgconf-2.so.4 being missing. Note that I added --set LD_LIBRARY_PATH to wrapProgram. I suspected it would suffice to add gnome.GConf to spotify's library path with patchelf --set-rpath, but apparently and in the presence of LD_LIBRARY_PATH set it doesn't.

[1] https://github.com/aforemny/nixpkgs/blob/spotify/pkgs/applications/audio/spotify/default.nix
