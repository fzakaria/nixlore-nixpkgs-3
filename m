From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icedtea_web: 1.7.1 -> 1.8.3 (fixes CVE-2019-10185, CVE-2019-10181, CVE-2019-10182)
Date: Sat, 10 Aug 2019 15:26:54 +0000
Message-ID: <66422.c520157366@nixpkgs.nixlore.dev>
In-Reply-To: <66422@nixpkgs.nixlore.dev>
References: <66422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66422#issuecomment-520157366
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace thanks for the suggestions.

> Can we install the desktop items in postInstall ?

I can have a look, but FTR the main reason for the update was to patch the CVEs

> Also we should update the homepage.

Well spotted, I will fix that.

> I'm noticing there's attributes like adoptopenjdk-jre-bin. Perhaps we shouldn't touch this icedtea_web expression and add an adoptopenjdk-icedtea-web?

I am happy to add the `adoptopenjdk-icedtea-web` attribute, but I'd alias `icedtea_web` to it anyway. The existing 1.7 version is affected by serious CVEs and I'd rather get rid of it in master. I am working on backporting the patches for 1.7 on the 19.03 branch only.


Hope that this makes sense.
