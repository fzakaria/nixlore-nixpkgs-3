From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support]
Date: Mon, 26 Jun 2017 16:55:04 +0000
Message-ID: <26144.c311118318@nixpkgs.nixlore.dev>
In-Reply-To: <26144@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144#issuecomment-311118318
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to close this until i have a chance to polish it.  (next week)
Still needs to be done for this version: 
- Possibly bump to 3.7.11->3.7.12 
- Fix PYTHONPATH issues: using makeWrapper breaks .py imports on examples, etc. Need to use pythonEnv
- Add dynamic PYTHONPATH/GRC_BLOCKS_PATH so gnuradio-* extensions can be used via nix-shell -p gnuradio-* without needing gnuradio-wrapper to bundle all of it together

Since GR-3.8 is coming soon with some breaking changes, I may be able to work on that too. Of note
- Use of qwt6 with qt5
- Python 3
- Possible changes to plugins
