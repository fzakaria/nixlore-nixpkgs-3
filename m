From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Submit/cups update
Date: Wed, 13 Nov 2013 15:45:56 +0000
Message-ID: <1120.c28405364@nixpkgs.nixlore.dev>
In-Reply-To: <1120@nixpkgs.nixlore.dev>
References: <1120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1120#issuecomment-28405364
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Please not that its getting harder to maintain because the modules now build custom cups related packages using deep override. So in the end versionedDerivation does not make a big difference IMHO.

As I said previously this is "work in progress" and we can change details. Its more important that we fix the remaining ps printing issue, printing test pages and get more testers.
See cupsPackages in old/new module to see the "deep overriding mess".
However its the only way I found to achieve a  goal: allow testing different cups versions.
