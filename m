From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: 1.2.3 -> 1.3.1
Date: Thu, 03 Aug 2017 11:35:10 +0000
Message-ID: <27891.c319944154@nixpkgs.nixlore.dev>
In-Reply-To: <27891@nixpkgs.nixlore.dev>
References: <27891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27891#issuecomment-319944154
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor there are 3 parts to this package, the free, the spotify-blob and the package itself that combines both + the list of optional plugins. The free part has a hard dependency checked by the build on both gstreamer and the base plugin from `gst_all_1`, while the package itself (the composite) adds the optional list of plugins to a bash env passed at runtime to the the application.

Would it be better if I took instead two args named `gstreamer` and `gst-plugin-base` and assign those at the moment of callpackage from the version in `gst_all_1`? What I dislike with this option is that the package will not build with the default version of these package and require the V1 so it really does have a dependency on exactly `gst_all_1.gstreamer` and `gst_all_1.gst-plugin-base`. Is there another way to explicit that?
