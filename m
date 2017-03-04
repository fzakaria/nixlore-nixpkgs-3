From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox and Chromium "set as default" not including wrapper
Date: Sat, 04 Mar 2017 18:14:43 +0000
Message-ID: <4370.c284169907@nixpkgs.nixlore.dev>
In-Reply-To: <4370@nixpkgs.nixlore.dev>
References: <4370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4370#issuecomment-284169907
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I fixed the wrapper to work with 0834dbc (https://github.com/vcunat/nixpkgs/pull/2), but we get another issue.

When we update firefox, we end up with a different /nix path, which firefox considers as a different browser. If you restart firefox (for example when installing addons) then you get the not-your-default-browser" warning.

Investaigating MOZ_APP_LAUNCHER as solution, but I start to think that https://github.com/NixOS/nixpkgs/issues/4370#issuecomment-168336980 may be the most general solution.
