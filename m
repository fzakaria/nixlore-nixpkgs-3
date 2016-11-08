From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: Make config an attribute set
Date: Tue, 08 Nov 2016 00:44:30 +0000
Message-ID: <20218.c259010844@nixpkgs.nixlore.dev>
In-Reply-To: <20218@nixpkgs.nixlore.dev>
References: <20218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20218#issuecomment-259010844
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, when you had multiple modules adding a certain option to the config it put it in multiple times and used the last one. This is suboptimal. With this it will only put the option once in the main.cf. Also if you have a setting that accepts a list and modules want to add just one item to that setting they would override each other.
My solution is a general abstraction not requiring special implementations for each setting to deal with these problems.
