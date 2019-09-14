From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot match interface types
Date: Sat, 14 Sep 2019 23:27:13 +0000
Message-ID: <49534.c531521380@nixpkgs.nixlore.dev>
In-Reply-To: <49534@nixpkgs.nixlore.dev>
References: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534#issuecomment-531521380
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @andir, yes, this happens on master and I believe on release 19-09 also.  I don't blame you for not wanting to waste time; ditto.  @arianvp, thanks for the tip!  I've included the output of those commands in the diagnostic zip file below.  This seemed like a good opportunity to use asciinema to convey the issue in a more tangible way.  I recorded and have included below two console sessions of the problem taken in parallel which illustrate the issue: one console session from the nixops deployer side and one console session from the server where some debugging is done both during the network outage and after the network outage.  Diagnostic/debug files collected during those videos are attached in the diagnostic zip file below.  The reverse patch of the commit in question is applied to the head of master nixpkgs and shown to resolve the issue.  The asciinema videos have a maximum console idle time of 2 seconds to keep the time of the video short.

Asciinema video 1: [Nixops bonding nic debugging deploy](https://asciinema.org/a/Xtmr2mKpcWJAX7kCnXPMl2liY)
Asciinema video 2: [Packet server bonding nic debugging session](https://asciinema.org/a/Iuh91UgopjbfMdZfbZTFKbhSD)
Files collected during the video: [diagnostic.zip](https://github.com/NixOS/nixpkgs/files/3613252/diagnostic.zip)

For the files, the naming is:
- Any files matching in*1 were taken during the outage
- Any files matching post*1 were taken after the outage was over, on the same commit
- Any files matching post*2 were taken after a deploy of the reverse patch
