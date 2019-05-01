From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WiP] gtk-doc: patch the on-line DocBook XSL paths to the local
Date: Wed, 01 May 2019 00:58:58 +0000
Message-ID: <56504.c488166392@nixpkgs.nixlore.dev>
In-Reply-To: <56504@nixpkgs.nixlore.dev>
References: <56504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56504#issuecomment-488166392
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The URI is, in the first place, an identifier of the stylesheet; the method the stylesheet will be obtained is independent of this. The primary source for locating the resources is the XML catalog; the fact that the URI can be used as a web URL is secondary and should not bother us – we, as packagers, are responsible for making the proper catalogs available.

I like the idea of limiting the scope where docbook-xsl is available to gtk-doc. In nixpkgs, sometimes the runtime dependencies of build tools are made available through dependencies of the depending package. This is usually done when the dependency is only used for a specific subsystem of the build tool (e.g. PDF generation) and we do not want to increase the closure of the tool for people who only need HTML export. However, since DocBook support will almost always be used, adding the stylesheet as a direct dependency to gtk-doc makes sense.

I am not very fond of patching over the URI with store path directly, though. I would rather rely on the catalogs still (perhaps using `wrapProgram`). The path you used is no longer the [correct one](https://github.com/NixOS/nixpkgs/pull/60270).
