From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.5.5 -> 4.5.9
Date: Mon, 15 Apr 2019 22:03:21 +0000
Message-ID: <59639.c483435476@nixpkgs.nixlore.dev>
In-Reply-To: <59639@nixpkgs.nixlore.dev>
References: <59639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59639#issuecomment-483435476
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should update https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/lsp-plugins/default.nix, see 4.5.8 changelog:

 - Linux Studio Plugins `1.1.7` has new filters in its parametric equalizer that
 are implemented just like the biquad filters found in Equalizer APO. A very
 popular equalizer used in Windows. This will help PulseEffects users to
 properly use headphone correction curves that were designed with Equalizer APO
 filters in mind. Just choose `APO (DR)` as mode in each band menu. You can have
  more information about why this is a useful feature here
https://github.com/wwmm/pulseeffects/issues/421 and here
https://github.com/sadko4u/lsp-plugins/issues/29.

### Note for packagers
- PulseEffects will probably still work with older Linux Studio Plugins versions.
But I would expect some errors printed in the system log if the user tries to
choose the APO filter.
