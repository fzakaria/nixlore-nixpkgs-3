From: "lemmarathon" <lemmarathon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak: cannot run Firefox Nightly
Date: Tue, 22 May 2018 17:52:08 +0000
Message-ID: <40928.c391082184@nixpkgs.nixlore.dev>
In-Reply-To: <40928@nixpkgs.nixlore.dev>
References: <40928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40928#issuecomment-391082184
X-GitHub-Login: lemmarathon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further testing, this seems to be a Sway bug, as Nightly launches fine in Weston and GNOME. When running in Sway, a Web Content process is created, but no GUI appears. Perhaps related to https://github.com/swaywm/sway/issues/571? Issue seems to be resolved upstream in the wlroots branch. Avoid running in Sway as a temporary workaround.
