From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype crashes when using qt4 built with gcc5.3. qt4-xml-patterns needs to be factored out. (was: Skype crash when starting in 16.03-beta)
Date: Wed, 27 Apr 2016 21:11:38 +0000
Message-ID: <14234.c215230614@nixpkgs.nixlore.dev>
In-Reply-To: <14234@nixpkgs.nixlore.dev>
References: <14234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14234#issuecomment-215230614
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think other packages might need them, and we have a lot. All need to be compiled. Generally it's expected that system Qt 4 has all components built. I'm also not sure about disabling exceptions -- applications might rely on them -- this might not even be detected in other way than running all the Qt 4 packages.

It's interesting that _this_ helps. I begin to suspect more and more some bug in GCC, but the codebase is too huge and we deal with a proprietary blob on the other side -- very difficult to come up with MRE...
