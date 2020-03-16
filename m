From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: enhance script for the generated expressions
Date: Mon, 16 Mar 2020 14:56:31 +0000
Message-ID: <82067.c599582196@nixpkgs.nixlore.dev>
In-Reply-To: <82067@nixpkgs.nixlore.dev>
References: <82067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82067#issuecomment-599582196
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the generation: it seems that we are facing all kinds of new problems compared to several months ago. I did some investigation and the sad conclusion is that you need some kind of imperative program to properly process it.

Some packages, for example, have the same name and version identifiers, but different zip files. For example some entries are split between operaing systems. The XSL stylesheets make the assumption that there is only one entry per package/version. That used to work in 99% of all cases, but now it seems that the amount of packages that deviate from this has grown.

It seems that Google also has weird ways to configure package repository metadata.

I think manual tweaking for now is unavoidable, until we have adjusted the XSL stylesheets to become more robust. Or when we have come up with a more robust conversion strategy,

So I agree, let's just integrate this. As long as the test pass I'm fine with it.
