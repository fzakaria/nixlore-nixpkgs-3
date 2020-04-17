From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gn: 20190403 -> 2020-03-09
Date: Fri, 17 Apr 2020 19:38:34 +0000
Message-ID: <83290.c615429530@nixpkgs.nixlore.dev>
In-Reply-To: <83290@nixpkgs.nixlore.dev>
References: <83290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83290#issuecomment-615429530
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We shouldn't use ${pkgs.gn} to build chromium.

I don't necessarily disagree (would e.g. be easier to maintain), but why does this apply to Chromium specifically? There aren't any tagged releases for `gn` so IMO this applies to any package that depends on `gn`. And due to the lack of any tagged release it would IMO make the most sense to base the `gn` version on the current Chromium release (stable channel). Otherwise, how would we decided when to update gn and to which version?

> First, it breaks other software

Did this PR break anything?

> and second, it is not always possible: one day pkgs.chromium and pkgs.chromiumBeta will require different gn

This is currently the case due to breaking gn changes. We therefore simply override gn for the beta and dev channels.
