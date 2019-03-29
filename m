From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox configurable
Date: Fri, 29 Mar 2019 19:50:15 +0000
Message-ID: <58195.c478128226@nixpkgs.nixlore.dev>
In-Reply-To: <58195@nixpkgs.nixlore.dev>
References: <58195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195#issuecomment-478128226
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have suggested to upstream these patches before accepting this changes in Nixpkgs. Unfortunately I do not think these patches would be accepted upstream because they are adding the option for a user to work-around the enterprise settings, using environment variables, which are meant to be controlled by the administrator.

Knowing that these extra patches are unlikely to make it upstream, this implies that firefox-wrappers will not work as expected with pre-built versions of Firefox.

Thus I wonder, is there any reason why our firefox-wrapper does not clone the content of the firefox directory and wrap the copied binary, in which case you can easily place the `mozilla.cfg` file and `distribution/policies.json` at the top-level of the firefox install directory.

No?

Apart from these remarks, I love the intent and I wanted these features for a while!
