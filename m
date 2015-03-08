From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django error
Date: Sun, 08 Mar 2015 10:21:50 +0000
Message-ID: <3139.c77742253@nixpkgs.nixlore.dev>
In-Reply-To: <3139@nixpkgs.nixlore.dev>
References: <3139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3139#issuecomment-77742253
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a short explanation to this problem in #3134. The main problem is that `manage.py` is wrapped by the generic builder (since it wraps all files with +x flag set) so the `{{ project_name }}` is not changed since it exists in another file after the wrapping.
