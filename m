From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quote paths in makeWrapper
Date: Mon, 20 Mar 2017 13:11:00 +0000
Message-ID: <23511.c287754347@nixpkgs.nixlore.dev>
In-Reply-To: <23511@nixpkgs.nixlore.dev>
References: <23511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23511#issuecomment-287754347
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, wait, I was just tricked by Bash again. `"${foo[@]}"` is interpreted as "expand an array into separate arguments" so my example above expands to `wrapProgram a b c` which breaks `wrapProgram`.
