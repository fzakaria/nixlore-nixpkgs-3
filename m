From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] ns-3: init at 28.0
Date: Tue, 14 Nov 2017 02:17:39 +0000
Message-ID: <31346.c344124209@nixpkgs.nixlore.dev>
In-Reply-To: <31346@nixpkgs.nixlore.dev>
References: <31346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31346#issuecomment-344124209
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the gsl part as it' not about speed but about precision and this is not used in core so I had not tested it.
I added the --profile switch so that people can build in release mode (ns3 default is debug)
People should instead override the package to use their own library. I suspect there is not much value in having this in binary cache as ns3 users are likely to override the defaults buildInputs and so on. I think I could add the attribute to enforce local build.

As for the options that don't work, I moved them to a ` let ... in `so that the current progress is not lost.
```
+let
+  # there are various problems with manual generation see PR #31346
+  # once those are solved, promote it to an option
+  withManual = false;
+
+  # required packages are not in mainline yet
+  generateBindings = false;
+in
```
