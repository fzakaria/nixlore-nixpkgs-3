From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions
Date: Tue, 14 Jul 2015 13:07:27 +0000
Message-ID: <8793.c121233515@nixpkgs.nixlore.dev>
In-Reply-To: <8793@nixpkgs.nixlore.dev>
References: <8793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8793#issuecomment-121233515
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >    Thus the extensions would have to be listed with their checksum, in order to verify that you are not downloading a compromised version.
> 
> The extensions are served over https. Doesn't that implicitly guarantee that we can't retrieve compromised versions? (The identity of the addons.mozilla.org host is validated using a chain of certificates starting at the root certificate installed on our system. The data transferred between AMO and our system is encrypted).

No, the security of the transport does not ensure that the content is not changed.  Plus we use the checksum to store the compressed version in the nix store.

> >    Can we get a listing with all addons versions?
> 
> Haven't found a web service or something more accessible unfortunately. I can only think of web page parsing to extract all that information.

Hum … I don't think scrapping any website is a good idea.  Maybe @clouserw will have a better idea on how to get a list of all addons with their checksums.

> As a side note, there is the possibility to specify & lock-down a lot of the configuration options for firefox at install time, using an enterprise version of firefox with a slower release cycle - have a look at the documentation. Could this be a potential new firefox-esr package?

We don't need an ESR version to change the preferences of Firefox, but I will not recommend abusing this, as this will provide a different user experience.
