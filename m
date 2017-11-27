From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Semantically tag CVE patches
Date: Mon, 27 Nov 2017 17:29:11 +0000
Message-ID: <15660.c347258449@nixpkgs.nixlore.dev>
In-Reply-To: <15660@nixpkgs.nixlore.dev>
References: <15660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15660#issuecomment-347258449
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to pick up the discussion. [vulnix](https://github.com/flyingcircusio/vulnix) is now able to recognize CVE patches if they are named accordingly. I think this presents a practical solution for Domen's first point in the original description.

This means:
* If a package has published vulnerabilities, but the derivation contains patches that have CVE identifiers in their file names, these vulns are filtered out. Example: unzip
* If upstream releases a fixed version which is not listed in the CVE database and we update, everything is fine anyway. Example: postgresql
* If a single patch fixes several CVEs, its file name should contain all of them.
* If all of the above fails, we can still employ vulnix' whitelist feature NixOS-wide. Note that the whitelist feature is currently not ready for general use.

Comments?
