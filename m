From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove PKG_CONFIG_PATH from profileRelativeEnvVars
Date: Wed, 19 Aug 2015 20:17:56 +0000
Message-ID: <9339.c132768128@nixpkgs.nixlore.dev>
In-Reply-To: <9339@nixpkgs.nixlore.dev>
References: <9339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9339#issuecomment-132768128
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Some more thoughts. Correct me if I'm wrong.)

If we remove PKG_CONFIG_PATH, we're basically saying "this is not a package you should install in your profile". Why would we do that? Is it because pkg-config is a "developer tool", as opposed to "end user application"? Where to draw the line between the two? (I don't think there is a definite line...)

And if we are going to dictate what kind of packages users install to their profiles, we better do it in a user friendly style. Like having a mechanism for _actually_ preventing packages from being installed in a profile; there could be an assert of some sort with a friendly message. Without such a mechanism, we'd be providing a very user un-friendly system; "wait... so I'm allowed to install this, but the developers have _intentinally_ broken it when installed this way?".
