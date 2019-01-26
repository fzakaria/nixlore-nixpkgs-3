From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.overcommit: init at 0.46.0
Date: Sat, 26 Jan 2019 01:25:18 +0000
Message-ID: <54263.c457787994@nixpkgs.nixlore.dev>
In-Reply-To: <54263@nixpkgs.nixlore.dev>
References: <54263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54263#issuecomment-457787994
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that ruby needs to be installed along with overcommit to get this working. How can I tell nix to do so?

The way to fix this is to make the overcommit hook a wrapper that sets the RubyGems environment variables, and then loads the real hook.

Now, doing this is easier said than done, and it’s taken me a whole evening to figure out how to, because I don’t think we’ve ever had a situation like this before, but I have it working now.

Do you mind if I just push a commit to your branch?
