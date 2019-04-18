From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ship usual Python packages with QGIS
Date: Thu, 18 Apr 2019 19:57:32 +0000
Message-ID: <59842.c484666382@nixpkgs.nixlore.dev>
In-Reply-To: <59842@nixpkgs.nixlore.dev>
References: <59842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59842#issuecomment-484666382
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by "custom plugins", @lsix?

I'd expect that if I install QGIS, I can install all plugins it offers me in its built-in plugin manager from the official QGIS plugin repository (https://plugins.qgis.org/plugins/), just like I can install arbitrary compatible Firefox plug-ins from addons.mozilla.org in Firefox.

The community-provided plugins are an integral part of the QGIS ecosystem and QGIS isn't a dev tool where we can expect the users to craft a dedicated `shell.nix` for every separate project, so having the variant with these packages in NixPkgs seems prudent. I do like your idea of using your `extraPythonPackages` mechanism for that, but I think the `qgis` attribute should then point to the variant _with_ those "default extra packages", e.g.:
```nix
{
  #…
  qgisMinimal = …;
  qgis = qgisMinimal.override { extraPythonPackages = (ps: [ ps.… ]); };
  #…
}
```

Unless there's a strong reason not to go that way, of course.

(I'm not quite happy with the name `qgisMinimal`, but it seems at least better than the `qgisWithoutDeps` I first thought of. Any suggestions for alternatives?)
