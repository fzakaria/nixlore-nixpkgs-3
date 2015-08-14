From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos module for accepting licenses
Date: Fri, 14 Aug 2015 08:25:34 +0000
Message-ID: <9234.c131018729@nixpkgs.nixlore.dev>
In-Reply-To: <9234@nixpkgs.nixlore.dev>
References: <9234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9234#issuecomment-131018729
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Hm, so what do you suggest, how should I expose, e.g., the oraclejavabcl to the user? Should I create an option in nixpkgs.config instead? Would that be better than going down the black-listing approach?
I understand that there is little benefit in what one can do from simply reproducing all nixpkgs.config options in NixOS, but sometimes I find it still very useful to have a proper NixOS option. For example, I very often consult http://nixos.org/nixos/options.html to check for options, and I think commonly used settings like, e.g., license related options should show up there as well. It's a great strength of NixOS to have such a powerful module system where, e.g., documented options can be centralized into one place, and with this PR I just try to extend the module system in that spirit---and of course to also make oraclejdk be downloaded automatically ;)

@jcumming Thank you very much for your thoughts, but ideally I want to get a solution for oraclejdk that works within nixpkgs. But maybe an integrated override option is the way to go!
