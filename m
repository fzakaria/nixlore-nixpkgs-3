From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Sun, 20 Dec 2026 19:54:32 +0000
Message-ID: <570970.r6432171336@nixpkgs.nixlore.dev>
In-Reply-To: <570970@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#pullrequestreview-6432171336
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220195432.yOBk3TkzSXx6fJdPjf56UuRs-A1fLrAh8eZ0oAQBI_0@z>

Hi! Thanks for working on this. I have two comments;

1. With `ytdlp_source = "nightly"` (or `"stable"`), I expect that the add-on uses its own `yt-dlp`, which does not know about the Deno from Nixpkgs. Does YouTube still work in this case? If not, could we patch the add-on so that it finds the Deno that the default Nixpkgs `yt-dlp` uses?

2. The lock does not cover the "Select Deno version" and "Update Deno now" buttons. They download the upstream Deno, which does not run on NixOS. Should we disable these buttons as well?

Also, `yt-dlp` ships the solver scripts itself, so I am not sure we need the `yt_dlp_ejs` link.
