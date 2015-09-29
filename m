From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.plugins: add custom builder
Date: Tue, 29 Sep 2015 19:28:03 +0000
Message-ID: <10125.c144164087@nixpkgs.nixlore.dev>
In-Reply-To: <10125@nixpkgs.nixlore.dev>
References: <10125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10125#issuecomment-144164087
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good comments and exactly why I like to have a review :-)

I got the idea to use a custom builder from wanting to introduce the special install shell functions and otherwise have the build be a generic one. But for this simple case I think your solution is much cleaner so I switched to that one. I made the `installHelpers` variable "file local" since it is of fairly limited use outside `buildEclipsePlugin` and `buildEclipseUpdateSite`.
