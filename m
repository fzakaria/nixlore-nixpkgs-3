From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox package (59.0.2) is missing icon in 18.03
Date: Sat, 07 Apr 2018 01:48:37 +0000
Message-ID: <38536.c379423750@nixpkgs.nixlore.dev>
In-Reply-To: <38536@nixpkgs.nixlore.dev>
References: <38536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38536#issuecomment-379423750
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar  Indeed, that would solve the issue.  
`/run/current-system/sw/lib/firefox/browser/chrome/icons/default/` contains all the icon files (default{16,32,48,64,128}.png) in my live system, but they are linked to `/run/current-system/sw/lib/firefox/browser/icons/` (notice the absent "chrome") according to https://github.com/NixOS/nixpkgs/blob/staging-18.03/pkgs/applications/networking/browsers/firefox/wrapper.nix

Thank you very much for cross-finding this!
