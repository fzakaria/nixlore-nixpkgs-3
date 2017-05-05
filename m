From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rebuild fails with whitespace in attribute
Date: Fri, 05 May 2017 02:14:07 +0000
Message-ID: <25516.c299355399@nixpkgs.nixlore.dev>
In-Reply-To: <25516@nixpkgs.nixlore.dev>
References: <25516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25516#issuecomment-299355399
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whitespace is the problem, ``{ guest ok = true; }`` is invalid but ``{ "guest ok" = true; }`` works. The example encloses the attribute name in quotes as it is written but when it is rendered the quotes disappear. Unfortunately wrapping the example in ``literalExample`` does not fix this.

@davidak Do you think mentioning this whitespace issue in the description would be enough?
