From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Chrome's libpdf and pepper flash binary plugins
Date: Mon, 10 Mar 2014 20:34:41 +0000
Message-ID: <1798.c37230707@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798#issuecomment-37230707
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I have made some changes and I am much happier with the result.

First, I renamed wrapFirefox to wrapBrowser and took out the Firefox-specific parts. I also made midori use wrapBrowser instead of wrapFirefox.

Then I made chromiumWrapper use wrapBrowser directly on the libexec binary, instead of using wrapFirefox to wrap the chromium wrapper. This means that now, the chromiumWrapper derivation only wraps the chromium binary once, rather than twice, which is a nice improvement!

Finally I added an extraFlags parameter to wrapBrowser, which allows any browser to add (configurable) extra flags to the wrapper. Then I made chromiumWrapper use the extraFlags argument to pass the flags required to run the pepper plugins.

BTW, this also means that I have fixed my previous mistake of having to recompile chromium whenever we modify the plugin configuration.

Note that even though chromiumWrapper only wraps the binary once now, I still left the existing wrapper in the chromium derivation, because some people might prefer to use vanilla chromium rather than the chromiumWrapper with plugins.

I hope the end result is now much better than previous approaches.
