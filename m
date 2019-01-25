From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undeclared identifier '__inline_isnanl' on Darwin
Date: Fri, 25 Jan 2019 21:15:27 +0000
Message-ID: <54586.c457731207@nixpkgs.nixlore.dev>
In-Reply-To: <54586@nixpkgs.nixlore.dev>
References: <54586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54586#issuecomment-457731207
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah most of our stuff is 10.10/10.11ish. libm is the main exception I think. We probably shouldn't set MACOSX_DEPLOYMENT_TARGET and make software rely on feature detection though.

We don't want users to have to accept the Xcode agreement. By using that header, I think it could make us technically fall under that agreement:

https://www.apple.com/legal/sla/docs/xcode.pdf

Maybe we can patch it though? I'm not sure what needs __inline_isnanl vs just plain old isnan though?

/cc @copumpkin
