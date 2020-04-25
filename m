From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specifying a trailing-slash-less path with nginx alias feature results in path traversal error
Date: Sat, 25 Apr 2020 23:39:28 +0000
Message-ID: <86025.c619455245@nixpkgs.nixlore.dev>
In-Reply-To: <86025@nixpkgs.nixlore.dev>
References: <86025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86025#issuecomment-619455245
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so a correction: it was actually complaining about the URL paths themselves, ie. `/shadow` and `/knex-mirror`.

If we consider this invalid, perhaps the module should just auto-append `/` here? (Rather than for the `alias` option, like I suggested originally)
