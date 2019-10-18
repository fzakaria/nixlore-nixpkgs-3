From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Fri, 18 Oct 2019 21:50:45 +0000
Message-ID: <60788.c543967619@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-543967619
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started refactoring the database options and also adding createLocally options for smtp (postfix) and redis, with the overall goal of reducing the number of necessary options to set for the average setup, thus making it more user-friendly.

Unfortunately I found it very hard to find information on the mastodon configuration variables, and I couldn't figure out how to use a unix socket for postgresql yet. 
This prevents me from completing the database.createLocally implementation because we can not automatically create a user with a password.
