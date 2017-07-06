From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible strategy to resolve the neverending CoreFoundation purity woes on Darwin
Date: Thu, 06 Jul 2017 08:09:22 +0000
Message-ID: <24693.c313326870@nixpkgs.nixlore.dev>
In-Reply-To: <24693@nixpkgs.nixlore.dev>
References: <24693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24693#issuecomment-313326870
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A complete proposal of a design should reference Apple documentation for every assertion made.

So, a strategy I would recommend is:
* Write an experiment on your own machine
* Announce outcome of experiment
* Write some tests to make your experiment reproducible for others, so they don't need to take your word for it and it can be used to see if Apple breaks certain contracts
* Based on the experiments, write a complete proposal for a design, which could have additional insights/optimizations
* Implement based on the design a production ready solution

I think some split of these tasks would be good, in order to avoid a two year long issue.
