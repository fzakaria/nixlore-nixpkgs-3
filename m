From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Django 1.8 is EOL
Date: Thu, 12 Mar 2020 01:08:20 +0000
Message-ID: <52679.c597956044@nixpkgs.nixlore.dev>
In-Reply-To: <52679@nixpkgs.nixlore.dev>
References: <52679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52679#issuecomment-597956044
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking a look at this as I work through bugs tagged security.

Django 1.8 is EOL, and has multiple known CVEs. It's already marked insecure in nixpkgs, and has been for 12 months (2019-01-30).

The only reason 1.8 is still in nixpkgs is because of the Graphite NixOS module. Graphite is still being updated upstream, and now works with more recent Django versions. However, nobody has updated the NixOS module.

Given that installing Graphite has generate knownVulnerabilities errors for >1 year, I propose to simply delete the Graphite NixOS module, and the closure of insecure packages that it depends on.
