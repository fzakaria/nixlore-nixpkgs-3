From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Finding JetBrains IntelliJ IDEA easier
Date: Sun, 04 Sep 2016 07:05:08 +0000
Message-ID: <18241.c244587734@nixpkgs.nixlore.dev>
In-Reply-To: <18241@nixpkgs.nixlore.dev>
References: <18241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18241#issuecomment-244587734
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_IntelliJ is to IDEA what Chromium is to Chrome._ I've previously made an attempt to package intellij, see #8130, but finally dropped it since was to much effort with too little value added. The motivation is:
1. Then there wasn't any real changes between the final built intellij dist and IDEA from Jetbrains.
2. Dependencies of java programs usually rely on third party repos and pre compiled jars anyway, some are missing signatures.
3. There are circular dependencies in intellij which are messy.

That being said I would still like to do this since I think it is still preferable to have stuff reproducible from source. In such case then yes there would be an intellij attribute in nixpkgs. I think it is preferable with a separation of the two, even if it is a little frustrating at first and that the name should be avoided/reserved in the eventuality that we do see a native from source build of intellij.

But I'm open to change if people think I'm wrong. Please downvote this comment if you think we should add "Intellij" to the description field or upvote otherwise. This issue should then be easy to resolve by the end of Sept.
