From: "GlennS" <GlennS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't add new plugins to Kibana
Date: Thu, 14 Feb 2019 02:49:41 +0000
Message-ID: <16795.c463465656@nixpkgs.nixlore.dev>
In-Reply-To: <16795@nixpkgs.nixlore.dev>
References: <16795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16795#issuecomment-463465656
X-GitHub-Login: GlennS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built a custom version of Kibana 6.5.1 adding in the [LogTrail](https://github.com/sivasamyk/logtrail) plugin.

I'm putting some information about how I did it here, in case it helps someone.

Plugins go into `$out/libexec/kibana/plugins/$pluginName`, so I modified the `installPhase` of the Kibana package to include:
`ln -s "${logtrail.src}/logtrail" "$out/libexec/kibana/plugins/logtrail"`.

Kibana has an _optimize_ step which minifies CSS and JS. It runs this on first startup (or whenever Kibana's `system.basePath` property changes). This will fail, because the directory it's trying to write to is read only.

I see two ways to get around this:

 1. Run Kibana once as part of the install: `$out/bin/kibana --elasticsearch.requestTimeout 1 || echo "Kibana optimize step complete."`. This is probably the correct thing for Nix (once these bundles are build, you should really be able to use them anywhere without rebuilding them), but I wasn't able to convince Kibana not to rebuild its bundles, so I abandoned this approach.
 2. Set the `optimize.bundleDir` Kibana config setting to something mutable. I created a `/var/lib/kibana/bundles` directory. This is what I ended up doing.

It looks like future versions of Kibana will do option _(2)_ by default: https://github.com/elastic/kibana/issues/5071 https://github.com/elastic/kibana/pull/25944
