From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: python2 -> python3
Date: Tue, 05 Nov 2019 04:23:51 +0000
Message-ID: <72813.c549657237@nixpkgs.nixlore.dev>
In-Reply-To: <72813@nixpkgs.nixlore.dev>
References: <72813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72813#issuecomment-549657237
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Evils-Devils are you referring to the `(wxGTK.override { withGtk2 = false; })` part? I am aware of the `wxGTK = wxGTK30;` call, but if you look in its build expression it uses gtk2 unless you set that to false. And if I remember correctly the build fails otherwise.

I'm not familiar with `nix-review`, I'll look into it. However, this builds fine for me (i.e. `nix-build -A kicad`). Not sure why we would get different results.
