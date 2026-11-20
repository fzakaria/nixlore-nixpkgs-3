From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-desktop: init at 19.39161.1
Date: Fri, 20 Nov 2026 17:12:40 +0000
Message-ID: <587988.c7045782504@nixpkgs.nixlore.dev>
In-Reply-To: <587988@nixpkgs.nixlore.dev>
References: <587988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587988#issuecomment-7045782504
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120171240.--4UJ1SGY0CEc1XYDWW8vCQu8r9eG1kYof1JoOl6ETQ@z>

Thank you for the reviews @recutita @FraioVeio. It seems that local VM Cowork option is no longer available since October 6th, and only remains in the package for compatibility with sessions started before it, I'm changing the default to false, and renaming to withLocalCowork.

I'm also applying the suggested corrections about the libraries. And after reviewing the package statically, I found out that libuuid and libXtst are listed as Depends, and libayatana-appindicator as Recommends, but neither is ever used. I also tested basic software functionality and found no attempt to load them in the logs. Not sure if nixpkgs has a policy about this, I'm removing them for cleanliness, though the first 2 would add nothing to the closure size and the last one only 1.1 MiB.
