From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Unquote most URLs
Date: Sat, 08 Sep 2018 18:15:11 +0000
Message-ID: <46378.c419662806@nixpkgs.nixlore.dev>
In-Reply-To: <46378@nixpkgs.nixlore.dev>
References: <46378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46378#issuecomment-419662806
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I also found that the url type fails for the characters I mentioned above: `$#;(`. While `$` is mostly used when using variables in a URL (which is a legitimate thing to do of course), `#`, `;`, and `(` are used as well. So these URLs would have to be strings (or am I just missing some escaping rules?) meaning that using the URL type will always include inconsistencies.

I haven't found other places where I can link this thread yet, but I'll keep looking :)
