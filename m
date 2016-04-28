From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype crashes when using qt4 built with gcc5.3. qt4-xml-patterns needs to be factored out. (was: Skype crash when starting in 16.03-beta)
Date: Thu, 28 Apr 2016 16:10:53 +0000
Message-ID: <14234.c215480165@nixpkgs.nixlore.dev>
In-Reply-To: <14234@nixpkgs.nixlore.dev>
References: <14234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14234#issuecomment-215480165
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this investigation! It sounds even worse than I have imagined. Either way, to summarize:
1. Qt doesn't use exceptions internally at all, except for QtXmlPatterns, or at least isolates them from client code, so `-no-exceptions` doesn't change any semantics. 
2. With some work we can build QtXmlPatterns separately, as Gentoo example shows. 
3. Actually separating Qt4 would be too much work and because of (1) doesn't really bring any benefit w.r.t. this issue. 

## Is this correct? If it is, then let's proceed with your plan! We may need to do additional investigation to ensure that (1) holds ; I can look at Qt's codebase later today.

Nikolay.
