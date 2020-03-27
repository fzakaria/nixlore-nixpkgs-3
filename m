From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Fri, 27 Mar 2020 11:17:25 +0000
Message-ID: <82939.c604945664@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-604945664
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd still like to make the following change: Add `withH264 ? true` argument to `mediastreamer2`. Then, the plugin handling is a bit easier and it's also easy to add more plugins similarly in the future. This PR now removed support for plugins, but I need to add it back. I'm just thinking that I could do it a bit differently than patching mediastreamer to support an environment variable to define path to the plugins and then wrapping relevant files so that this environment variable is defined. In my opinion, adding `withH264 ? true` argument is cleaner and I guess that's how it's done in many other packages. Any comments before I do that?
