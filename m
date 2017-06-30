From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: global: GTAGSCONF path
Date: Fri, 30 Jun 2017 21:27:31 +0000
Message-ID: <26971.c312376683@nixpkgs.nixlore.dev>
In-Reply-To: <26971@nixpkgs.nixlore.dev>
References: <26971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26971#issuecomment-312376683
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley The PR was complete garbage and `GTAGSCONF` should never have been set and certainly not via `--prefix`. `--set` would have been an option, but would be equally stupid based on the documentation https://www.gsp.com/cgi-bin/man.cgi?section=5&topic=gtags.conf#4, because presumably a user would want to override `GTAGSCONF` by pointing to a location in their home dir, for example.

The author had an immediate problem and fixed it for his use case, but didn't care about the general case. So, what should have happened was an injection of the location of the default location of the configuration file into probably the source code and `GTAGSCONF` should be left alone, such that users can override it on a by need basis. 

With this analysis, this is now ready for implementation.
