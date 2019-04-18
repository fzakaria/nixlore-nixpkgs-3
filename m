From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.rygel: fix build
Date: Thu, 18 Apr 2019 11:09:03 +0000
Message-ID: <59824.c484457585@nixpkgs.nixlore.dev>
In-Reply-To: <59824@nixpkgs.nixlore.dev>
References: <59824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59824#issuecomment-484457585
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I must have forgotten to test Rygel once I started focusing on GUPnP.  Otherwise, I do not understand how could I have missed this.

The issue with docs is that they still depend on old GUPnP:

```
error: Package `gupnp-1.0' not found in specified Vala API directories or GObject-Introspection GIR directories
error: Package `gupnp-1.0' not found in specified Vala API directories or GObject-Introspection GIR directories
```

Can you add the following patch https://gitlab.gnome.org/GNOME/rygel/issues/132#note_457444

and `docbook_xsl` and `docbook_xml_dtd_43`?
