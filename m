From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 31 Dec 2019 03:11:39 +0000
Message-ID: <76705.c569854765@nixpkgs.nixlore.dev>
In-Reply-To: <76705@nixpkgs.nixlore.dev>
References: <76705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76705#issuecomment-569854765
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about creating this mess, I was cherry-picking the compatible changes from #72074 and the did not notice changes in dependent files from master. `NIX_*` are in fact environment variables so they need to be strings, not arrays (and it is going to be enforced by #72074) – only because of these unnoticed conflicts the eval failed.

I have reverted your fixes and merged staging where proper fixes were introduced:

* `hspell`: 49e485925632fd1a75b29cc4334f69e8fc09464a
* `libreoffice`: 2093fa784a02b45628ed360d66cab75e5022eb96
* `virtualbox`’s `iasl`: 21280e418da32bb309be0ce5b97afac8efdbad1c

I have decided to restart the cycle by merging staging here because it also includes lot of build fixes to issues I introduced yesterday, even if they do not impact evaluation.
