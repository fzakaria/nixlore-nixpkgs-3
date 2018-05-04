From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Fri, 04 May 2018 18:40:45 +0000
Message-ID: <35063.c386696380@nixpkgs.nixlore.dev>
In-Reply-To: <35063@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#issuecomment-386696380
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this.

My goal was to make it possible to add patches from my company's fork of yarn on top of the yarn package, but changing its src attribute to the actual source of the project still doesn't reach that goal: it turns out that `buildNodePackage` has an empty unpack phase by default, so the patch phase will always fail to find the files to patch.

I've made a private package which I believe achieves this goal.  After I'm sure, I'll upstream any changes I think would actually be improvements.
