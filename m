From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange openjdk8/jre collisions on master
Date: Wed, 10 Jun 2015 18:31:19 +0000
Message-ID: <8262.c110865671@nixpkgs.nixlore.dev>
In-Reply-To: <8262@nixpkgs.nixlore.dev>
References: <8262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8262#issuecomment-110865671
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to some changes I made to how we propagate the derivations. I'll take a look at fixing the outputs of jdk and jre so that they don't collide since we were simply duplicating outputs before and making them independent.
