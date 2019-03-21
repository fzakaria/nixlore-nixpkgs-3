From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building ISO takes excessive amounts of time+memory
Date: Thu, 21 Mar 2019 15:25:32 +0000
Message-ID: <57984.c475275479@nixpkgs.nixlore.dev>
In-Reply-To: <57984@nixpkgs.nixlore.dev>
References: <57984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57984#issuecomment-475275479
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just tried this on an EC2 m5a.24xlarge instance to see if it would actually complete.

It maxed out all 371GB of memory and only used a single core. After about ~30 minutes it finally crashed from a stack overflow.

I should also note that the issue does not occur if the overlay line is removed from the configuration.
