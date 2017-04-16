From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.dnsExtensionMechanism = true as default breaks my DNS queries in 17.03
Date: Sun, 16 Apr 2017 17:32:19 +0000
Message-ID: <24433.c294363806@nixpkgs.nixlore.dev>
In-Reply-To: <24433@nixpkgs.nixlore.dev>
References: <24433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24433#issuecomment-294363806
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm this with an _arcadyan_ router, which is a default router of my ISP (Orange). With **wireshark** I noticed that sometimes an A entry goes to `ANSWERS` section and an EDNS pseudo entry goes to `ADDITIONAL` section, and sometimes in reverse. In the latter case I get _"Name or service not known"_. I glanced over RFC, and  it seems, that the latter behavior is incorrect.

Disabling `dnsExtensionMechanism` fixes the problem.
