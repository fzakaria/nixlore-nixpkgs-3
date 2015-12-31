From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-qt: make wireshark-qt build and run again
Date: Thu, 31 Dec 2015 12:33:57 +0000
Message-ID: <12048.c168186536@nixpkgs.nixlore.dev>
In-Reply-To: <12048@nixpkgs.nixlore.dev>
References: <12048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12048#issuecomment-168186536
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti you where right, i think i got a bit carried away with the PR.
I deleted most of the unnecessary code.
zlib is required by gtk and qt versions of wireshark.
the wireshark-qt binary seems to be called "wireshark".

I will debug some more as it seems that building wireshark-gtk from master results in a broken binary as well:
    libpangocairo-1.0.so.0 => not found
    libcairo.so.2 => not found
    libgdk_pixbuf-2.0.so.0 => not found
    libpango-1.0.so.0 => not found
I will adjust the build includes accordingly
