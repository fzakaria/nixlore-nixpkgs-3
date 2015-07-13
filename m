From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions
Date: Mon, 13 Jul 2015 20:10:30 +0000
Message-ID: <8793.c121040224@nixpkgs.nixlore.dev>
In-Reply-To: <8793@nixpkgs.nixlore.dev>
References: <8793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8793#issuecomment-121040224
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thus the extensions would have to be listed with their checksum, in order to verify that you are not downloading a compromised version.

The extensions are served over `https`. Doesn't that implicitly guarantee that we can't retrieve compromised versions? (The identity of the `addons.mozilla.org` host is validated using a chain of certificates starting at the root certificate installed on our system. The data transferred between `AMO` and our system is encrypted).

> Do addon.m.o have a static address for addons?
- `https://addons.mozilla.org/firefox/downloads/latest/<id>/addon-<id>-latest.xpi`  for latest version
- `https://addons.mozilla.org/firefox/downloads/file/<id>/<name>-<version>-<applications>-<platform>.xpi` for specific version (`<applications>` seems to be either `fx` for FF only or `tb+fx` for FF & Thunderbird, `<platform>` seems to be `linux`).

> Can we get a listing with all addons versions?

Haven't found a web service or something more accessible unfortunately. I can only think of web page parsing to extract all that information.

---

I found [another tutorial](https://mike.kaply.com/2012/02/09/integrating-add-ons-into-firefox/) about how to integrate add-ons into firefox. [The corresponding tool](https://addons.mozilla.org/en-US/firefox/addon/cck2wizard/) may allow installing a list of extensions after firefox has been installed. I will investigate further.

---

As a side note, there is the possibility to specify & lock-down a lot of the configuration options for firefox at install time, using an enterprise version of firefox with a slower release cycle - [have a look at the documentation](https://developer.mozilla.org/en-US/Firefox/Enterprise_deployment#Example_configuration_file). Could this be a potential new `firefox-esr` package?
