From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpdf: 4.00 -> 4.02
Date: Tue, 12 Nov 2019 18:05:24 +0000
Message-ID: <68616.c553018948@nixpkgs.nixlore.dev>
In-Reply-To: <68616@nixpkgs.nixlore.dev>
References: <68616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68616#issuecomment-553018948
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir You're waiting on a 5.0 release that will have patches for those cve's, or is it that patches have been committed but they're not included in a release? If they're committed we could just apply those here.

Though looking at https://www.xpdfreader.com/download.html, I don't see a source repo.

> The main thing for me is, that previous to this, i could install xpdf fine, after this, I have to opt into allowing known vulnerabilities to install the package. Which some power users may care about, but I think most people don't. @worldofpeace what do you think?

I think this change should be backported, but without `permittedInsecurePackages` it won't evaluate.
I do think we should use this meta attribute feature, but to be backported to stable we can't use it because it will fail to evaluate for current users. Hopefully before 20.03 there will be a release.

@sikmir Can you move the `knownVulnerabilities` to a separate commit? Otherwise LGTM.

~I should investigate https://github.com/NixOS/nixpkgs/pull/68616#discussion_r324054717 also.~
https://github.com/NixOS/nixpkgs/pull/68616#discussion_r345363388
