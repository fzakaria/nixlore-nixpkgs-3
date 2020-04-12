From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sun, 12 Apr 2020 23:52:38 +0000
Message-ID: <85039.c612694251@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-612694251
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > determine what config options are needed
> 
> `CONFIG_EDAC_DEBUG` is needed for testing.

that's mostly a note to myself, the dependencies need some config too and i should summarize them for when i get around to writing the nixos test

> > DIMM labels
> 
> The format is:

I wasn't sure if the content at `/etc/ras/dimm_labels.d/` was indeed that of [their example labels](https://github.com/mchehab/rasdaemon/blob/master/labels/dell) or some generated output because the example ones don't get installed (at least on debian)

I'll probably link to the dell file and any user supplied entries in `/etc/ras/dimm_labels.d/`
and to a `mainboard` definition in `/etc/ras/mainboard`, which unlike what the man page says, [seems to be located there](https://github.com/mchehab/rasdaemon/blob/master/util/ras-mc-ctl.in#L64)
(everything related to `labels` and `mainboard` seems to be reused from `edac-utils`, hence the remnant `/etc/edac/` from `edac-ctl(8)`)

@maxeaubrey thanks for the `--print-labels` output, it clarifies what the "label" numbers mean, could you show me the output of `sudo ras-mc-ctl --guess-labels`?
