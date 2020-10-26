From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make netrc actually useful
Date: Mon, 26 Oct 2020 22:33:45 +0000
Message-ID: <41000.c716860439@nixpkgs.nixlore.dev>
In-Reply-To: <41000@nixpkgs.nixlore.dev>
References: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000#issuecomment-716860439
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox @bobvanderlinden

The builtin fetchers like builtin.fetchurl all respect netrc-file option. So just use these for your private sources and you’ll be fine. 

There is no need to rewrite the packages in nixpkgs which rely on the “legacy” fetchers since they are all open source anyway. 

The only issue you might encounter would be if any of the x2nix (like node2nix etc) tools you use to generate nix expressions for your private packages still utilise the legacy fetchers, in which case you might have try to persuade the author of given tool to migrate to the builtin fetchers.
