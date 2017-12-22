From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added a gstreamer in dependencies
Date: Fri, 22 Dec 2017 16:49:39 +0000
Message-ID: <32975.r85354210@nixpkgs.nixlore.dev>
In-Reply-To: <32975@nixpkgs.nixlore.dev>
References: <32975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32975#pullrequestreview-85354210
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Adding an argument to derivation function is not enough to register a dependency, you also need to add it to `buildInputs` or such. Morever, `gstreamer` attribute contains the legacy version of GStreamer, the one Rhytmbox needs is in `gst_all_1.gstreamer` which is already there: https://github.com/NixOS/nixpkgs/blob/73a0d95b96d9aecc9c0ed6fa4407e1537170db53/pkgs/applications/audio/rhythmbox/default.nix#L46
