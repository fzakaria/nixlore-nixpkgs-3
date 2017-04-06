From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Learn from Ubuntu's AWS-optimized kernel tweaks
Date: Thu, 06 Apr 2017 11:59:13 +0000
Message-ID: <24674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24674
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ubuntu just released some work on an AWS-optimized kernel with a blog post [here](https://insights.ubuntu.com/2017/04/05/ubuntu-on-aws-gets-serious-performance-boost-with-aws-tuned-kernel/). I think we already have most of the features they mention (ENA support, possibly the others) but I'm sure there's a lot to learn from their kernel config that could help us on EC2.

If we want concrete outcomes of this ticket, I'd say someone should enumerate ways in which our kernel config differs from theirs and figure out if it's accidental or intentional, and whether it makes sense to adopt their change to that option. Then we'd (probably) modify our kernel config and reap the wonderful benefits 😄 if there are conflicting goals, I guess it could make sense to fork our kernel config and give AWS instances a dedicated one, but I'd rather avoid that if we can.

cc @edolstra @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24674
