From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Asciidoctor: add pygments.rb (highlighter) to Gemfile
Date: Thu, 09 Feb 2017 16:36:15 +0000
Message-ID: <22474.c278696538@nixpkgs.nixlore.dev>
In-Reply-To: <22474@nixpkgs.nixlore.dev>
References: <22474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22474#issuecomment-278696538
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm indeed there are a couple of source highlighter for `asciidoctor`: 
  - highlightjs: builtin (don't require any extra gem) but won't render in pdf
  - [coderay:](http://coderay.rubychan.de/) requires a separate gem, less languages supported
  - [pygments](http://pygments.org/languages/) : requires a separate gem, many languages supported
  - prettify: don't know much about it but it didn't match my requirements at the time. I am not sure it is still active.

My personal requirement is to have `haskell` supported in html and pdf. AFAIK only `pygments` can do that.

As a extra note, the PR just add `pygments` as a possible choice. You can still use `hightlightjs` if you wish so.

We can either include all possible highlighters or wait for a request before doing so.
