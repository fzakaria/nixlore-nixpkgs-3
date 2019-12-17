From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LastPass extension not working with FF 71.
Date: Tue, 17 Dec 2019 19:12:11 +0000
Message-ID: <75818.c566706215@nixpkgs.nixlore.dev>
In-Reply-To: <75818@nixpkgs.nixlore.dev>
References: <75818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75818#issuecomment-566706215
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swapped [the patch](https://github.com/NixOS/nixpkgs/blob/release-19.09/pkgs/applications/networking/browsers/firefox/fix-ff71-lto.patch) for [the one from the upstream bug tracker](https://phabricator.services.mozilla.com/D56876) and this appears to have fixed my particular issue. Logging in / out using the extension works and so does filling in credentials. Have not tested anything beyond this single extension. Tested on top of d40f024a3ba99c4964ce5612b860d9de5fe06eb4.

/cc @fpletz @andir @Ma27 in case they can offer any feedback on whether the patch currently included may need to reviewed / revisited.
