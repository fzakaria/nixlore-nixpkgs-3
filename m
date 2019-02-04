From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to add local modifications to firejail profiles without modifying the derivation
Date: Mon, 04 Feb 2019 10:29:35 +0000
Message-ID: <39757.c460198121@nixpkgs.nixlore.dev>
In-Reply-To: <39757@nixpkgs.nixlore.dev>
References: <39757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39757#issuecomment-460198121
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a fairly serious issue, considering many firejail profiles do not work as default. So far, I have managed to get by by setting up files in /etc/firejail/{name}.local, which nowadays does work, but this is impure. Wouldn't there be a way to configure the NixOS firejail profiles so they attempt to grab custom profiles from a folder of our choice? I imagine adding a `programs.firejail.customProfiles` option that points Nix to a folder (one we can place within /etc/nixos/) where it can find custom profiles that will override the default ones in case they are present there could solve the problem. This could be done within the wrapper script (if a custom profile exists, use that, otherwise, use the generic profile for this program).
